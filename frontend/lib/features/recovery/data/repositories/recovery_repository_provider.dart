import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cradlely/features/recovery/data/repositories/recovery_repository.dart';
import 'package:cradlely/main.dart';

final recoveryRepositoryProvider = Provider<RecoveryRepository>((ref) {
  final dio = ref.watch(dioProvider);
  final recoveryPlanBox = ref.watch(recoveryPlanBoxProvider);
  final activitiesBox = ref.watch(activitiesBoxProvider);
  final checkInsBox = ref.watch(checkInsBoxProvider);
  final contentBox = ref.watch(contentBoxProvider);
  
  return RecoveryRepository(
    dio: dio,
    recoveryPlanBox: recoveryPlanBox,
    activitiesBox: activitiesBox,
    checkInsBox: checkInsBox,
    contentBox: contentBox,
  );
}); 