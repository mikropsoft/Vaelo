import 'package:flutter/widgets.dart';

import '../../../core/domain/hue.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/pressable.dart';
import '../domain/journal.dart';

String moodLabel(AppLocalizations l10n, Mood mood) => switch (mood) {
  Mood.rough => l10n.journalMoodRough,
  Mood.low => l10n.journalMoodLow,
  Mood.steady => l10n.journalMoodSteady,
  Mood.good => l10n.journalMoodGood,
  Mood.radiant => l10n.journalMoodRadiant,
};

Hue moodHue(Mood mood) => switch (mood) {
  Mood.rough => Hue.clay,
  Mood.low => Hue.iris,
  Mood.steady => Hue.sky,
  Mood.good => Hue.leaf,
  Mood.radiant => Hue.gold,
};

/// A hand-drawn face whose smile follows the mood.
class MoodFace extends StatelessWidget {
  const MoodFace({super.key, required this.mood, this.size = 44, this.faded = false});

  final Mood mood;
  final double size;
  final bool faded;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final hue = moodHue(mood);
    return Semantics(
      label: moodLabel(context.l10n, mood),
      child: CustomPaint(
        size: Size.square(size),
        painter: _FacePainter(
          mood: mood,
          fill: colors.hue(hue).withValues(alpha: faded ? 0.16 : 0.9),
          line: faded ? colors.hueInk(hue) : const Color(0xFF14181F),
        ),
      ),
    );
  }
}

class _FacePainter extends CustomPainter {
  const _FacePainter({required this.mood, required this.fill, required this.line});

  final Mood mood;
  final Color fill;
  final Color line;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final center = Offset(s / 2, s / 2);
    canvas.drawCircle(center, s / 2, Paint()..color = fill);
    final stroke = Paint()
      ..color = line
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = s * 0.06;
    final bend = switch (mood) {
      Mood.rough => -0.13,
      Mood.low => -0.06,
      Mood.steady => 0.0,
      Mood.good => 0.10,
      Mood.radiant => 0.19,
    };
    final eyeY = s * 0.41;
    for (final x in [s * 0.34, s * 0.66]) {
      if (mood == Mood.radiant) {
        canvas.drawPath(
          Path()
            ..moveTo(x - s * 0.07, eyeY + s * 0.02)
            ..quadraticBezierTo(x, eyeY - s * 0.09, x + s * 0.07, eyeY + s * 0.02),
          stroke,
        );
      } else {
        canvas.drawCircle(Offset(x, eyeY), s * 0.047, Paint()..color = line);
      }
    }
    final mouthY = s * (0.64 - bend * 0.35);
    canvas.drawPath(
      Path()
        ..moveTo(s * 0.32, mouthY)
        ..quadraticBezierTo(s * 0.5, mouthY + s * bend * 2, s * 0.68, mouthY),
      stroke,
    );
  }

  @override
  bool shouldRepaint(_FacePainter old) =>
      old.mood != mood || old.fill != fill || old.line != line;
}

class MoodPicker extends StatelessWidget {
  const MoodPicker({super.key, required this.value, required this.onChanged, this.size = 48});

  final Mood? value;
  final ValueChanged<Mood> onChanged;
  final double size;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (final mood in Mood.values)
        Expanded(
          child: Pressable(
            onTap: () => onChanged(mood),
            selected: mood == value,
            semanticLabel: moodLabel(context.l10n, mood),
            excludeChildSemantics: true,
            scale: 0.86,
            child: Column(
              children: [
                AnimatedScale(
                  scale: mood == value ? 1.12 : 0.92,
                  duration: Motion.base,
                  curve: Motion.spring,
                  child: MoodFace(
                    mood: mood,
                    size: size,
                    faded: value != null && mood != value,
                  ),
                ),
                const SizedBox(height: 8),
                FitText(
                  moodLabel(context.l10n, mood),
                  textAlign: TextAlign.center,
                  textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.15),
                  style: context.text.micro.copyWith(
                    color: mood == value ? context.colors.ink : null,
                  ),
                ),
              ],
            ),
          ),
        ),
    ],
  );
}
