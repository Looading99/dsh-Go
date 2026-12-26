import 'package:dsh_app/remote/ssh/ssh_host_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('legacy joinHive in a saved SSH host is ignored and dropped', () {
    final parsed = SshHostConfig.fromJson({
      'id': 'ssh-legacy',
      'name': 'Old host',
      'host': 'example.test',
      'user': 'test',
      'joinHive': true,
    });
    expect(parsed, isNotNull);
    expect(parsed!.toJson().containsKey('joinHive'), isFalse);
    expect(parsed.toJson()['dshMode'], 'managed');
  });
}
