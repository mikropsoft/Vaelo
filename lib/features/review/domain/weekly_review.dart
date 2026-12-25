import '../../../core/domain/day.dart';

/// The week is named by its [DayRange.weekKey].
class WeeklyReview {
  const WeeklyReview({
    required this.id,
    required this.weekStart,
    required this.wins,
    required this.lessons,
    required this.updatedAt,
  });

  final int id;
  final Day weekStart;
  final String wins;
  final String lessons;
  final DateTime updatedAt;

  bool get isWritten => wins.isNotEmpty || lessons.isNotEmpty;
}

/// Something the user wants to get done during [weekStart]'s week.
class WeeklyIntention {
  const WeeklyIntention({
    required this.id,
    required this.weekStart,
    required this.title,
    required this.done,
    required this.sortOrder,
  });

  final int id;
  final Day weekStart;
  final String title;
  final bool done;
  final int sortOrder;
}

abstract interface class ReviewRepository {
  Stream<List<WeeklyReview>> watchReviews();
  Stream<List<WeeklyIntention>> watchIntentions();

  Future<void> saveReview({
    required Day weekStart,
    required String wins,
    required String lessons,
  });
  Future<void> addIntention(Day weekStart, String title);
  Future<void> setIntentionDone(int id, {required bool done});

  /// Moves the intention to the trash and returns its place there.
  Future<int?> deleteIntention(int id);
}
