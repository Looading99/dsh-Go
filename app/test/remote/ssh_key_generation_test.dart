import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:cryptography/cryptography.dart';
import 'package:dsh_app/remote/secret_store.dart';
import 'package:dsh_app/remote/ssh/ssh_key_generation.dart';
import 'package:dsh_app/remote/ssh/ssh_transport.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The raw signature inside an SSH wire signature (algorithm string, then blob).
Uint8List _signatureBytes(Uint8List wire) {
  final data = ByteData.sublistView(wire);
  var offset = 0;
  final typeLength = data.getUint32(offset);
  offset += 4 + typeLength;
  final signatureLength = data.getUint32(offset);
  offset += 4;
  return wire.sublist(offset, offset + signatureLength);
}

void main() {
  test('the public-key comment carries a short host tag', () {
    expect(SshKeyGenerator.commentForHost('ssh-0123456789abcdef'), 'dsh-go-01234567');
    expect(SshKeyGenerator.commentForHost('custom'), 'dsh-go-custom');
  });

  test('generates an unencrypted Ed25519 key that signs for its public half', () async {
    final made = await SshKeyGenerator.generateEd25519(comment: 'dsh-go-test');
    expect(made.privateKey, startsWith('-----BEGIN OPENSSH PRIVATE KEY-----'));
    final parts = made.publicKey.split(' ');
    expect(parts, hasLength(3));
    expect(parts[0], 'ssh-ed25519');
    expect(parts[2], 'dsh-go-test');

    final pairs = await DartSshTransport.decodePrivateKey(made.privateKey, null);
    expect(pairs, hasLength(1));
    expect(pairs.single.name, 'ssh-ed25519');
    final blob = pairs.single.toPublicKey().encode();
    expect(parts[1], base64.encode(blob));
    expect(made.fingerprint, 'SHA256:${base64.encode(crypto.sha256.convert(blob).bytes).replaceAll('=', '')}');

    final data = Uint8List.fromList([1, 2, 3]);
    final signature = pairs.single.sign(data).encode();
    expect(
      await Ed25519().verify(
        data,
        signature: Signature(
          _signatureBytes(signature),
          publicKey: SimplePublicKey(blob.sublist(blob.length - 32), type: KeyPairType.ed25519),
        ),
      ),
      isTrue,
    );
  });

  test('shows the same public key again from its saved private half', () async {
    final made = await SshKeyGenerator.generateEd25519(comment: 'dsh-go-again');
    final again = SshKeyGenerator.publicKeyOf(made.privateKey);
    expect(again?.publicKey, made.publicKey);
    expect(again?.fingerprint, made.fingerprint);
    expect(SshKeyGenerator.publicKeyOf('not a key'), isNull);
  });

  test('each call makes a different key', () async {
    final a = await SshKeyGenerator.generateEd25519(comment: 'dsh-go-a');
    final b = await SshKeyGenerator.generateEd25519(comment: 'dsh-go-b');
    expect(a.privateKey, isNot(b.privateKey));
    expect(a.publicKey, isNot(b.publicKey));
  });

  group('generated-key host secrets', () {
    late MemorySecretStore store;
    late ProviderContainer container;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      store = MemorySecretStore();
      container = ProviderContainer(overrides: [secretStoreProvider.overrideWithValue(store)]);
      addTearDown(container.dispose);
    });

    test('save stores only the private key; load and delete cover it', () async {
      final hosts = container.read(hostsProvider.notifier);
      await hosts.ready;
      const id = 'ssh-generated1';
      final key = await SshKeyGenerator.generateEd25519(comment: SshKeyGenerator.commentForHost(id));
      final config = SshHostConfig(
        id: id,
        name: 'Test host',
        host: 'example.test',
        user: 'test',
        auth: SshAuthMethod.generatedKey,
      );
      expect(
        await hosts.saveSsh(
          config,
          secrets: SshSecrets(
            password: 'stale password',
            privateKey: key.privateKey,
            passphrase: 'stale passphrase',
            attachToken: 'stale token',
          ),
        ),
        isTrue,
      );
      expect(store.values, {SshSecrets.privateKeyKey(id): key.privateKey.trim()});
      expect(SshHostConfig.fromJson(config.toJson())?.auth, SshAuthMethod.generatedKey);

      final loaded = await hosts.loadSecrets(id);
      expect(loaded.privateKey, key.privateKey.trim());
      expect(loaded.password, isNull);
      expect(loaded.passphrase, isNull);
      expect(SshKeyGenerator.publicKeyOf(loaded.privateKey!)?.publicKey, key.publicKey);

      expect(await hosts.removeSsh(id), isTrue);
      expect(store.values, isEmpty);
    });

    test('switching auth replaces the old kind of secret', () async {
      final hosts = container.read(hostsProvider.notifier);
      await hosts.ready;
      const id = 'ssh-generated2';
      final config = SshHostConfig(id: id, name: 'Test host', host: 'example.test', user: 'test');
      expect(await hosts.saveSsh(config, secrets: const SshSecrets(password: 'first')), isTrue);
      expect(store.values, {SshSecrets.passwordKey(id): 'first'});

      final key = await SshKeyGenerator.generateEd25519(comment: SshKeyGenerator.commentForHost(id));
      expect(
        await hosts.saveSsh(
          config.copyWith(auth: SshAuthMethod.generatedKey),
          secrets: SshSecrets(privateKey: key.privateKey, passphrase: 'must not stick'),
        ),
        isTrue,
      );
      expect(store.values, {SshSecrets.privateKeyKey(id): key.privateKey.trim()});

      expect(
        await hosts.saveSsh(
          config.copyWith(auth: SshAuthMethod.password),
          secrets: const SshSecrets(password: 'second'),
        ),
        isTrue,
      );
      expect(store.values, {SshSecrets.passwordKey(id): 'second'});
    });
  });
}
