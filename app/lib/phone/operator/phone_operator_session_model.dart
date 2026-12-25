import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'phone_operator_model.dart';

/// Phone operator models belonged to the on-device engine and its private
/// credentials. This build has no such engine: the picker has nothing to list.
Future<PhoneOperatorModel?> loadPhoneOperatorModel(Ref ref, String sessionId) async => null;

Future<List<ModelInfo>> listPhoneOperatorModels(Ref ref) async => const [];
