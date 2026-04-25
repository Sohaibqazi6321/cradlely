import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cradlely/features/recovery/data/repositories/recovery_repository.dart';
import 'package:cradlely/core/network/dio_provider.dart';

// Placeholder provider - we'll implement this properly later
final recoveryRepositoryProvider = Provider<RecoveryRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return RecoveryRepository(dio: dio);
}); 