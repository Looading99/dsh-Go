import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:cryptography/cryptography.dart' show Ed25519;
import 'package:dartssh2/dartssh2.dart' show OpenSSHEd25519KeyPair, SSHKeyPair;

/// A key pair generated on this phone, ready to be stored as an OpenSSH
/// private key. [privateKey] is never shown; [publicKey] is the one-line
/// OpenSSH form the person adds to the server's authorized_keys.
class SshGeneratedKey {
  const SshGeneratedKey({required this.privateKey, required this.publicKey, required this.fingerprint});

  /// Unencrypted OpenSSH private key (`-----BEGIN OPENSSH PRIVATE KEY-----`).
  final String privateKey;

  /// `ssh-ed25519 <base64> <comment>`.
  final String publicKey;

  /// `SHA256:<base64>` of the public key blob, as ssh-keygen -lf prints.
  final String fingerprint;
}

/// The public half of a key saved by the app, for showing it again.
class SshPublicKeyInfo {
  const SshPublicKeyInfo({required this.publicKey, required this.fingerprint});

  final String publicKey;
  final String fingerprint;
}

/// Generates and reads back the Ed25519 keys kept by the app.
abstract final class SshKeyGenerator {
  /// Public-key comment for a host: `dsh-go-<first 8 characters of its id>`.
  static String commentForHost(String hostId) {
    final raw = hostId.startsWith('ssh-') ? hostId.substring(4) : hostId;
    final tag = raw.replaceAll(RegExp(r'[^A-Za-z0-9]'), '');
    return 'dsh-go-${tag.length <= 8 ? tag : tag.substring(0, 8)}';
  }

  /// Makes one new Ed25519 pair. The private key is OpenSSH format without a
  /// passphrase: it is stored in the app's keystore and never displayed.
  static Future<SshGeneratedKey> generateEd25519({required String comment}) async {
    final pair = await Ed25519().newKeyPair();
    final seed = await pair.extractPrivateKeyBytes();
    final publicKey = (await pair.extractPublicKey()).bytes;
    if (seed.length != 32 || publicKey.length != 32) {
      throw StateError('Unexpected Ed25519 key length');
    }
    // OpenSSH stores an Ed25519 private key as the 32-byte seed followed by
    // the 32-byte public key.
    final privateKey = Uint8List.fromList([...seed, ...publicKey]);
    final key = OpenSSHEd25519KeyPair(Uint8List.fromList(publicKey), privateKey, comment);
    final blob = key.toPublicKey().encode();
    return SshGeneratedKey(
      privateKey: key.toPem(),
      publicKey: _publicKeyLine('ssh-ed25519', blob, comment),
      fingerprint: _fingerprint(blob),
    );
  }

  /// Reads the public half of a saved private key so it can be shown again.
  ///
  /// Only app-generated keys (unencrypted Ed25519) are inspected here, so no
  /// passphrase is needed. Returns null if [privateKey] cannot be parsed.
  static SshPublicKeyInfo? publicKeyOf(String privateKey) {
    try {
      final key = SSHKeyPair.fromPem(privateKey.trim()).first;
      final blob = key.toPublicKey().encode();
      final comment = (key.comment ?? '').trim();
      return SshPublicKeyInfo(publicKey: _publicKeyLine(key.name, blob, comment), fingerprint: _fingerprint(blob));
    } catch (_) {
      return null;
    }
  }

  static String _publicKeyLine(String type, Uint8List blob, String comment) =>
      '$type ${base64.encode(blob)}${comment.isEmpty ? '' : ' $comment'}';

  static String _fingerprint(Uint8List blob) =>
      'SHA256:${base64.encode(crypto.sha256.convert(blob).bytes).replaceAll('=', '')}';
}
