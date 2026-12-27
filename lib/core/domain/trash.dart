import 'day.dart';
import 'failures.dart';

enum TrashKind {
  task,
  habit,
  goal,
  note,
  event,
  entry,
  subscription,
  journal,
  focus,
  intention,
  category,
  account,
  transfer,

  /// One date of a repeating event, or all of them from one on.
  eventDate,
}

/// Something the user deleted. [content] holds its rows as JSON.
class TrashItem {
  const TrashItem({
    required this.id,
    required this.kind,
    required this.title,
    required this.content,
    required this.schema,
    required this.deletedAt,
  });

  /// How long deleted things can be brought back.
  static const keepDays = 30;

  final int id;
  final TrashKind kind;
  final String title;
  final String content;
  final int schema;
  final DateTime deletedAt;
}

abstract interface class TrashRepository {
  Stream<List<TrashItem>> watchAll();

  /// Puts something back where it was. Throws a [RestoreConflict] if its place
  /// was taken.
  Future<void> restore(int id);
  Future<void> empty();

  /// Removes what has been here for longer than [TrashItem.keepDays].
  Future<void> dropOld();
}

/// What was cut out of a repeating event: the date on [day], or with
/// [following] every date from there on.
class EventCut {
  const EventCut({required this.event, required this.day, this.following = false, this.until});

  factory EventCut.fromJson(Map<String, dynamic> json) => EventCut(
    event: json['event'] as int,
    day: Day.parse(json['day'] as String),
    following: json['following'] == true,
    until: Day.tryParse(json['until'] as String? ?? ''),
  );

  final int event;
  final Day day;
  final bool following;

  /// The end that the event had before.
  final Day? until;

  EventCut movedTo(Day day) =>
      EventCut(event: event, day: day, following: following, until: until);

  Map<String, Object?> toJson() => {
    'event': event,
    'day': day.iso,
    if (following) 'following': true,
    'until': ?until?.iso,
  };
}
