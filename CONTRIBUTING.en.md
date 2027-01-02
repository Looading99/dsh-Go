# Contributing

[中文](CONTRIBUTING.md) · [Project overview](README.md)

Contributions via [issues](https://github.com/Looading99/dsh-Go/issues/new/choose) and focused pull requests are welcome — including bug reports, fixes, feature improvements, documentation updates, tests and plugin work.

> This fork is an **Android-only, remote-only** slim client and maintains **Simplified Chinese and English** UI text only (other languages are out of scope for now). See [docs/fork-changes.md](docs/fork-changes.md) for boundaries. For protocol, data-format, permission or cross-module changes, please open an issue first to align on approach.

## Reporting issues

Include the app version, Android version and ABI, remote connection mode (SSH / direct DSH Web / DSH Remote) and minimal reproduction steps. For UI issues, attach redacted screenshots or short recordings.

For credential exposure, unauthorized access, approval bypasses or other security issues, follow [SECURITY.en.md](SECURITY.en.md) for private reporting.

## Development setup

See [docs/architecture.md](docs/architecture.md) for the code map. Ordinary development does not require release signing keys or publishing credentials.

- **Flutter / Dart**: match the repository's Flutter and Dart SDK versions.
- **Android**: JDK 17 and Android SDK / NDK matching the target ABI flavor.
- **Bridge / agent-host / plugin SDK**: Node.js 22.19 or later.

## Guidelines

- Keep each PR focused on one independently reviewable change without unrelated renames, formatting churn or directory moves.
- Maintain UI text in `app/lib/l10n/parts/*_{zh,en}.arb` only; never hand-edit generated files.
- Add tests covering behavior changes, and verify peer compatibility when changing client, bridge or external-agent protocols.
- Keep docs and comments concise: avoid process logs or per-patch contract docs; comment on why, boundaries and pitfalls.
- Document source, version and license when introducing or adapting third-party code.

## Local checks

This fork removed `.github/workflows/`; run relevant checks locally from the repository root:

**Flutter app:**

```bash
(cd app && flutter pub get && flutter analyze && flutter test)
```

**Device debugging & sideload builds:** use `bash tooling/build-apk.sh --side --debug -f arm64` for fast `.slim.test` sideload builds, or `bash tooling/dev-run.sh --side` for hot reload without affecting the `.slim` release install. Judge animation smoothness on release builds.

**Dart packages:**

```bash
(cd packages/dsh_client && dart pub get && dart analyze && dart test)
(cd packages/dsh_remote && dart pub get && dart analyze && dart test)
```

**Bridge & plugin SDK:**

```bash
node --test runtime/tests/bridge-*.test.mjs runtime/tests/session-deletion-route.test.mjs
(cd sdk/plugin-kit && npm install && npm test)
```

**Interface text (l10n):** edit `app/lib/l10n/parts/*_{zh,en}.arb`, then generate and verify:

```bash
python3 app/tool/l10n_merge.py
python3 app/tool/l10n_merge.py --check
```

**Bundled user guide:** maintain `app/assets/skills/dsh-go-guide/` (`SKILL.md`, `zh.md` and `en.md`) directly and keep both languages in sync.

**Plugin skill & documentation hygiene:**

```bash
node sdk/plugin-kit/scripts/sync-skill.mjs --check
python3 tooling/check_docs_hygiene.py
```

## PR checklist

1. Explain the problem, approach and before/after behavior.
2. List the checks actually run and their results (note any gaps such as missing device tests).
3. Include redacted screenshots for UI changes.
4. Review the diff to ensure no keys, personal paths, real conversations, device serials or build caches are included.
