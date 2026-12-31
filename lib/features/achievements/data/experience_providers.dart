import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/base_providers.dart';
import '../domain/experience.dart';
import 'drift_experience_repository.dart';

final experienceRepositoryProvider = Provider<ExperienceRepository>(
  (ref) => DriftExperienceRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final xpProvider = StreamProvider<List<XpEvent>>(
  (ref) => ref.watch(experienceRepositoryProvider).watchEvents(),
);
final unlocksProvider = StreamProvider<List<AchievementUnlock>>(
  (ref) => ref.watch(experienceRepositoryProvider).watchUnlocks(),
);
