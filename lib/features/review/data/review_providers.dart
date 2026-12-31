import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/base_providers.dart';
import '../domain/weekly_review.dart';
import 'drift_review_repository.dart';

final reviewRepositoryProvider = Provider<ReviewRepository>(
  (ref) => DriftReviewRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final reviewsProvider = StreamProvider<List<WeeklyReview>>(
  (ref) => ref.watch(reviewRepositoryProvider).watchReviews(),
);
final intentionsProvider = StreamProvider<List<WeeklyIntention>>(
  (ref) => ref.watch(reviewRepositoryProvider).watchIntentions(),
);
