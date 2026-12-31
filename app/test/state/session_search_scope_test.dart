import 'package:dsh_app/state/session_search.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a replacing search service is transient, not a host without search', () {
    expect(isContentSearchUnsupported(const DshRemoteException('gateway/service-unavailable', '')), isFalse);
    expect(isContentSearchUnsupported(const DshRemoteException('gateway/lookup-unavailable', '')), isFalse);
    expect(
      isContentSearchUnsupported(const DshRemoteException('gateway/method-unavailable', 'not mounted')),
      isTrue,
    );
    expect(
      isContentSearchUnsupported(const DshRemoteException('session/search-disabled', 'search is disabled')),
      isTrue,
    );
  });
}
