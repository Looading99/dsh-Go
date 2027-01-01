"""Exercise the shipped build-apk shell with tiny files and a fake Flutter.

No Flutter, Gradle, JVM or actual APK is built by these tests.
"""

import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest


ROOT = Path(__file__).resolve().parent.parent


class BuildApkRuntimeTest(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory(prefix="build-apk-runtime-")
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name)
        (self.root / "tooling").mkdir()
        (self.root / "app").mkdir()
        for name in ("build-apk.sh", "build_number.py"):
            shutil.copy2(ROOT / "tooling" / name, self.root / "tooling" / name)
        (self.root / "app/pubspec.yaml").write_text("version: 1.0.0+1\n")
        # Stand-in for tooling/check_apk_jni.py: notes each APK; JNI_CHECK_EXIT decides whether it passes.
        self.jni_file = self.root / "jni-checks.txt"
        (self.root / "tooling/check_apk_jni.py").write_text(
            "import os, sys\nopen(os.environ['RUNTIME_GATE_TEST_JNI'], 'a').write(sys.argv[1] + '\\n')\n"
            "sys.exit(int(os.environ.get('JNI_CHECK_EXIT', '0')))\n")
        self.calls_file = self.root / "flutter-calls.jsonl"
        tools = self.root / "bin"
        tools.mkdir()
        flutter = tools / "flutter"
        flutter.write_text(f"#!{sys.executable}\n" + '''import json, os, pathlib, sys
args = sys.argv[1:]
with open(os.environ['RUNTIME_GATE_TEST_CALLS'], 'a') as out:
    out.write(json.dumps(args) + '\\n')
if code := int(os.environ.get('RUNTIME_GATE_TEST_FLUTTER_EXIT', '0')):
    sys.exit(code)
flavor = args[args.index('--flavor') + 1]
mode = next((arg[2:] for arg in reversed(args) if arg in ('--release', '--debug', '--profile')), 'release')
apk = pathlib.Path('build/app/outputs/flutter-apk') / f'app-{flavor}-{mode}.apk'
apk.parent.mkdir(parents=True, exist_ok=True)
apk.write_bytes(b'fake APK: shell flow only')
''')
        flutter.chmod(0o755)
        aapt = tools / "aapt2"
        aapt.write_text(f"#!{sys.executable}\n" + '''print("package: name='fixture' versionCode='10251234' versionName='1.0.0'")
''')
        aapt.chmod(0o755)
        self.env = dict(os.environ, PATH=str(tools) + os.pathsep + os.environ["PATH"],
                        RUNTIME_GATE_TEST_CALLS=str(self.calls_file), RUNTIME_GATE_TEST_JNI=str(self.jni_file))

    def run_script(self, *args, keep_daemon=True):
        self.calls_file.unlink(missing_ok=True)
        env = dict(self.env)
        env.pop("CI", None)
        return subprocess.run(["bash", str(self.root / "tooling/build-apk.sh"),
                               *(["--keep-daemon"] if keep_daemon else ["--stop-daemon"]),
                               "--build-name", "1.0.0", "-n", "10251234", *args],
                              env=env, capture_output=True, text=True, timeout=15)

    def test_release_build_calls_flutter_and_checks_jni(self):
        result = self.run_script()
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(len(self.calls()), 1)
        checked = [Path(line).name for line in self.jni_file.read_text().splitlines()]
        self.assertEqual(checked, ["app-arm64-release.apk"])

    def test_an_apk_without_the_onnx_jni_classes_stops_the_build(self):
        self.env["JNI_CHECK_EXIT"] = "1"
        result = self.run_script()
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("proguard-rules.pro", result.stderr)

    def test_exit_cleanup_leaves_daemons_outside_gradle_stop_alive(self):
        android = self.root / "app/android"
        android.mkdir()
        stop_log = self.root / "gradle-stop.log"
        gradlew = android / "gradlew"
        gradlew.write_text('#!/bin/sh\nprintf "%s\\n" "$@" > "$RUNTIME_GATE_TEST_STOP_LOG"\n')
        gradlew.chmod(0o755)
        self.env["RUNTIME_GATE_TEST_STOP_LOG"] = str(stop_log)
        # Use the actual name predicate, but forward only our own peer's PID.
        # No unrelated workspace process can reach the shipped shell's kill.
        real_pgrep = shutil.which("pgrep")
        self.assertIsNotNone(real_pgrep)
        pgrep = self.root / "bin/pgrep"
        pgrep.write_text(f"#!{sys.executable}\nimport os, subprocess, sys\n"
                         f"pids = subprocess.check_output([{real_pgrep!r}, *sys.argv[1:]], text=True)\n"
                         "for pid in pids.splitlines():\n"
                         "    if pid == os.environ['RUNTIME_GATE_TEST_PEER_PID']: print(pid)\n")
        pgrep.chmod(0o755)
        for flutter_exit in (0, 23):
            for keep_daemon in (False, True):
                with self.subTest(flutter_exit=flutter_exit, keep_daemon=keep_daemon):
                    stop_log.unlink(missing_ok=True)
                    self.env["RUNTIME_GATE_TEST_FLUTTER_EXIT"] = str(flutter_exit)
                    # A stand-in for another version/home: Gradle's scoped stop
                    # leaves it alone; a global name-based SIGTERM reaches it.
                    peer = subprocess.Popen(["bash", "-c",
                                             "exec -a org.gradle.launcher.daemon.bootstrap.GradleDaemon sleep 30"])
                    self.env["RUNTIME_GATE_TEST_PEER_PID"] = str(peer.pid)
                    try:
                        result = self.run_script("--debug", keep_daemon=keep_daemon)
                        self.assertEqual(result.returncode, flutter_exit, result.stderr)
                        if keep_daemon:
                            self.assertFalse(stop_log.exists())
                        else:
                            self.assertEqual(stop_log.read_text().splitlines(), ["--stop", "-q"])
                        with self.assertRaises(subprocess.TimeoutExpired):
                            peer.wait(timeout=0.2)
                    finally:
                        peer.terminate()
                        peer.wait(timeout=5)

    def calls(self):
        if not self.calls_file.exists():
            return []
        return [json.loads(line) for line in self.calls_file.read_text().splitlines()]

    def test_all_complete_flavors_build_with_one_number(self):
        result = self.run_script("-f", "all")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual([args[args.index("--flavor") + 1] for args in self.calls()], ["arm64", "x64"])
        self.assertEqual({args[args.index("--build-number") + 1] for args in self.calls()}, {"10251234"})

    def test_debug_and_profile_work(self):
        for mode in ("debug", "profile"):
            with self.subTest(mode=mode):
                result = self.run_script("--" + mode, "-f", "x64")
                self.assertEqual(result.returncode, 0, result.stderr)
                self.assertEqual(len(self.calls()), 1)

    def test_dry_run_does_not_invoke_flutter(self):
        result = self.run_script("--dry-run", "-f", "all")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(self.calls(), [])
        self.assertEqual(result.stdout.count("flutter build apk"), 2)

    def test_leading_zero_build_number_uses_one_decimal_value(self):
        result = self.run_script("--debug", "-n", "00010251234")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(len(self.calls()), 1)
        args = self.calls()[0]
        self.assertEqual(args[args.index("--build-number") + 1], "10251234")
        self.assertIn("--dart-define=DSH_APP_VERSION=1.0.0", args)

    def test_placeholder_build_number_is_rejected_before_flutter(self):
        for value in ("1", "0001"):
            with self.subTest(value=value):
                result = self.run_script("--debug", "-n", value)
                self.assertNotEqual(result.returncode, 0)
                self.assertIn("reserved", result.stderr)
                self.assertEqual(self.calls(), [])

    def test_invalid_custom_build_number_is_rejected_before_flutter(self):
        for value in ("0", "0000", "2100000001"):
            with self.subTest(value=value):
                result = self.run_script("--debug", "-n", value)
                self.assertNotEqual(result.returncode, 0)
                self.assertIn("versionCode must be", result.stderr)
                self.assertEqual(self.calls(), [])

    def test_extra_mode_flags_cannot_bypass_the_release_gate(self):
        for arg in ("--release", "--profile", "--debug", "--no-debug", "--release=true"):
            with self.subTest(arg=arg):
                result = self.run_script("--debug", "--", arg)
                self.assertNotEqual(result.returncode, 0)
                self.assertIn("set by this script", result.stderr)
                self.assertEqual(self.calls(), [])


if __name__ == "__main__":
    unittest.main()
