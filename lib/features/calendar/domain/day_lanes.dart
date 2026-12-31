import 'dart:math' as math;

import '../../../core/domain/day.dart';
import 'agenda.dart';

/// A stretch of a day in minutes since midnight.
typedef DaySpan = ({int start, int end});

/// When [item] happens on [day]. Null if it has no time, or takes all day.
DaySpan? spanOn(AgendaItem item, Day day) {
  switch (item) {
    case EventAgenda(:final date, :final event):
      final from = event.startMinutes;
      if (from == null) return null;
      final start = day == date.startDay ? from : 0;
      final end = day == date.endDay ? event.endMinutes ?? from : Day.minutes;
      return start == 0 && end == Day.minutes
          ? null
          : (start: start, end: math.max(start, end));
    case TaskAgenda(:final minutes?, :final item):
      final planned = item.task.plannedMinutes ?? 0;
      return (start: minutes, end: math.min(minutes + planned, Day.minutes));
    case _:
      return null;
  }
}

/// Finds a place for each of [spans], which have to begin one after the other:
/// those that overlap stand side by side and share the width.
List<({int lane, int lanes})> lanesFor(List<DaySpan> spans) {
  final places = <({int lane, int lanes})>[];
  var first = 0;
  var ends = <int>[];
  final lanes = <int>[];
  void close() {
    for (var i = first; i < lanes.length; i++) {
      places.add((lane: lanes[i], lanes: ends.length));
    }
    first = lanes.length;
    ends = [];
  }

  for (final span in spans) {
    if (ends.isNotEmpty && ends.every((end) => end <= span.start)) close();
    var lane = ends.indexWhere((end) => end <= span.start);
    if (lane < 0) {
      lane = ends.length;
      ends.add(span.end);
    } else {
      ends[lane] = span.end;
    }
    lanes.add(lane);
  }
  close();
  return places;
}
