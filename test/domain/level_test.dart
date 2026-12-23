import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/features/achievements/domain/achievement.dart';
import 'package:vaelo/features/achievements/domain/experience.dart';

void main() {
  test('levels cost a little more each time', () {
    expect(LevelProgress(0).level, 1);
    expect(LevelProgress(99).level, 1);
    expect(LevelProgress(100).level, 2);
    expect(LevelProgress(249).level, 2);
    expect(LevelProgress(250).level, 3);
    expect(LevelProgress(120).toNext, 130);
  });

  test('every aura can be reached and the first ones are free', () {
    expect(Aura.values.where((a) => a.requiredLevel == 1).length, 2);
    for (final aura in Aura.values) {
      var xp = 0;
      for (var level = 1; level < aura.requiredLevel; level++) {
        xp += LevelProgress.costOf(level);
      }
      expect(LevelProgress(xp).level, aura.requiredLevel);
    }
  });
}
