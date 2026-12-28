import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../domain/day.dart';
import '../domain/hue.dart';
import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import '../theme/theme.dart';
import 'buttons.dart';
import 'fit_text.dart';
import 'glass.dart';
import 'month_grid.dart';
import 'overlays.dart';
import 'pressable.dart';
import 'side_swipe.dart';

/// The answer of a picker that can also clear the value.
class Picked<T> {
  const Picked(this.value);
  final T? value;
}

Future<Picked<Day>?> pickDay(
  BuildContext context, {
  required Day today,
  Day? initial,
  Day? first,
  Day? last,
  String? title,
  bool clearable = false,
}) => showVSheet(
  context,
  builder: (context) => _DaySheet(
    title: title ?? context.l10n.pickerDate,
    today: today,
    initial: initial,
    first: first,
    last: last,
    clearable: clearable,
  ),
);

class _DaySheet extends StatefulWidget {
  const _DaySheet({
    required this.title,
    required this.today,
    required this.initial,
    required this.first,
    required this.last,
    required this.clearable,
  });

  final String title;
  final Day today;
  final Day? initial;
  final Day? first;
  final Day? last;
  final bool clearable;

  @override
  State<_DaySheet> createState() => _DaySheetState();
}

class _DaySheetState extends State<_DaySheet> {
  late Day _month = (widget.initial ?? widget.today).startOfMonth;

  bool _allowed(Day day) =>
      (widget.first == null || !day.isBefore(widget.first!)) &&
      (widget.last == null || !day.isAfter(widget.last!));

  void _choose(Day day) {
    if (_allowed(day)) Navigator.of(context).pop(Picked(day));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final nextWeek = context.fmt.week(widget.today).end.addDays(1);
    final shortcuts = [
      (l10n.dayToday, widget.today),
      (l10n.dayTomorrow, widget.today.addDays(1)),
      (l10n.dayNextWeek, nextWeek),
    ].where((s) => _allowed(s.$2)).toList();

    return VSheet(
      title: widget.title,
      trailing: widget.clearable && widget.initial != null
          ? LinkAction(
              label: l10n.commonClear,
              onTap: () => Navigator.of(context).pop(const Picked<Day>(null)),
            )
          : null,
      child: Column(
        children: [
          LayoutBuilder(
            builder: (context, box) {
              const gap = 8.0;
              final perRow = AmountRow.isBelow(context) ? 2 : 3;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (final (label, day) in shortcuts)
                    SizedBox(
                      width: (box.maxWidth - gap * (perRow - 1)) / perRow,
                      child: VButton(
                        label: label,
                        kind: ButtonKind.glass,
                        compact: true,
                        expand: true,
                        onTap: () => _choose(day),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 14),
          MonthPager(
            month: _month,
            gap: 8,
            onChanged: (month) => setState(() => _month = month),
            child: AnimatedSize(
              duration: Motion.base,
              curve: Motion.ease,
              alignment: Alignment.topCenter,
              child: MonthGrid(
                month: _month,
                onTap: _choose,
                cellBuilder: (context, day) => DayCell(
                  day: day,
                  selected: day == widget.initial,
                  today: day == widget.today,
                  enabled: _allowed(day),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A month below its name, which the arrows and a swipe to the side change.
class MonthPager extends StatelessWidget {
  const MonthPager({
    super.key,
    required this.month,
    required this.onChanged,
    this.last,
    this.gap = 14,
    required this.child,
  });

  final Day month;
  final ValueChanged<Day> onChanged;

  /// Latest month that can be shown.
  final Day? last;
  final double gap;

  /// The days of [month].
  final Widget child;

  @override
  Widget build(BuildContext context) => SideSwipe(
    onStep: (step) {
      final next = month.addMonths(step);
      if (MonthSwitcher.reaches(next, last)) onChanged(next);
    },
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MonthSwitcher(month: month, last: last, onChanged: onChanged),
        SizedBox(height: gap),
        child,
      ],
    ),
  );
}

/// The month name between two arrows.
class MonthSwitcher extends StatelessWidget {
  const MonthSwitcher({
    super.key,
    required this.month,
    required this.onChanged,
    this.last,
    this.detail,
  });

  final Day month;
  final ValueChanged<Day> onChanged;

  /// Which days belong to it, if they are not those of the calendar month.
  final String? detail;

  /// Latest month that can be shown.
  final Day? last;

  static bool reaches(Day month, Day? last) =>
      last == null || !month.isAfter(last.startOfMonth);

  @override
  Widget build(BuildContext context) {
    final next = month.addMonths(1);
    final canAdvance = reaches(next, last);
    return Row(
      children: [
        IconOrb(
          icon: VIcon.back,
          label: context.l10n.pickerPreviousMonth,
          size: 42,
          onTap: () => onChanged(month.addMonths(-1)),
        ),
        Expanded(
          child: Column(
            children: [
              Text(
                context.fmt.monthYear(month),
                textAlign: TextAlign.center,
                style: context.text.heading,
              ),
              if (detail != null)
                Text(detail!, textAlign: TextAlign.center, style: context.text.caption),
            ],
          ),
        ),
        Opacity(
          opacity: canAdvance ? 1 : 0.35,
          child: IconOrb(
            icon: VIcon.forward,
            label: context.l10n.pickerNextMonth,
            size: 42,
            onTap: canAdvance ? () => onChanged(next) : null,
          ),
        ),
      ],
    );
  }
}

/// Picks a time as minutes after midnight.
Future<Picked<int>?> pickTime(
  BuildContext context, {
  int? initial,
  String? title,
  bool clearable = false,
}) => showVSheet(
  context,
  builder: (context) => _TimeSheet(
    title: title ?? context.l10n.pickerTime,
    initial: initial,
    clearable: clearable,
  ),
);

class _TimeSheet extends StatefulWidget {
  const _TimeSheet({required this.title, required this.initial, required this.clearable});

  final String title;
  final int? initial;
  final bool clearable;

  @override
  State<_TimeSheet> createState() => _TimeSheetState();
}

class _TimeSheetState extends State<_TimeSheet> {
  late int _minutes = widget.initial ?? 9 * 60;

  @override
  Widget build(BuildContext context) {
    final fmt = context.fmt;
    final l10n = context.l10n;
    final hour = _minutes ~/ 60;
    final minute = _minutes % 60;

    void setHour(int value) => setState(() => _minutes = value * 60 + minute);
    void setMinute(int value) => setState(() => _minutes = hour * 60 + value);

    return VSheet(
      title: widget.title,
      scrollable: false,
      trailing: widget.clearable && widget.initial != null
          ? LinkAction(
              label: l10n.commonClear,
              onTap: () => Navigator.of(context).pop(const Picked<int>(null)),
            )
          : null,
      footer: VButton(
        label: l10n.pickerUseTime(fmt.time(_minutes)),
        expand: true,
        onTap: () => Navigator.of(context).pop(Picked(_minutes)),
      ),
      child: SizedBox(
        height: context.roomy(190),
        child: Row(
          // A time reads from hour to minute in every language.
          textDirection: TextDirection.ltr,
          children: [
            Expanded(
              child: Wheel(
                count: 24,
                initial: hour,
                loop: true,
                semanticLabel: l10n.pickerHour,
                format: fmt.hour,
                onChanged: setHour,
              ),
            ),
            Text(':', style: context.text.title),
            Expanded(
              child: Wheel(
                count: 60,
                initial: minute,
                loop: true,
                semanticLabel: l10n.pickerMinute,
                format: (i) => i.toString().padLeft(2, '0'),
                onChanged: setMinute,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Wheel extends StatefulWidget {
  const Wheel({
    super.key,
    required this.count,
    required this.initial,
    required this.format,
    required this.onChanged,
    required this.semanticLabel,
    this.loop = false,
  });

  final int count;
  final int initial;
  final String Function(int index) format;
  final ValueChanged<int> onChanged;
  final String semanticLabel;
  final bool loop;

  @override
  State<Wheel> createState() => _WheelState();
}

class _WheelState extends State<Wheel> {
  late final _controller = FixedExtentScrollController(initialItem: widget.initial);
  late int _selected = widget.initial;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _move(int step) => _controller.animateToItem(
    _controller.selectedItem + step,
    duration: Motion.quick,
    curve: Curves.easeOut,
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final items = [
      for (var i = 0; i < widget.count; i++)
        Center(
          child: AnimatedDefaultTextStyle(
            duration: Motion.quick,
            style: i == _selected
                ? context.text.figure
                : context.text.figure.copyWith(fontSize: 19, color: colors.inkFaint),
            child: FitText(widget.format(i)),
          ),
        ),
    ];
    return Semantics(
      label: widget.semanticLabel,
      value: widget.format(_selected),
      increasedValue: widget.format((_selected + 1) % widget.count),
      decreasedValue: widget.format((_selected - 1) % widget.count),
      onIncrease: () => _move(1),
      onDecrease: () => _move(-1),
      excludeSemantics: true,
      child: Stack(
        alignment: Alignment.center,
        children: [
          GlassPanel(
            radius: 16,
            shadow: false,
            strong: true,
            padding: EdgeInsets.zero,
            child: SizedBox(height: context.roomy(46), width: double.infinity),
          ),
          ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (rect) => const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0x00000000),
                Color(0xFF000000),
                Color(0xFF000000),
                Color(0x00000000),
              ],
              stops: [0, 0.32, 0.68, 1],
            ).createShader(rect),
            child: ListWheelScrollView.useDelegate(
              controller: _controller,
              itemExtent: context.roomy(44),
              diameterRatio: 1.8,
              physics: const FixedExtentScrollPhysics(),
              onSelectedItemChanged: (i) {
                final index = i % widget.count;
                HapticFeedback.selectionClick();
                setState(() => _selected = index);
                widget.onChanged(index);
              },
              childDelegate: widget.loop
                  ? ListWheelChildLoopingListDelegate(children: items)
                  : ListWheelChildListDelegate(children: items),
            ),
          ),
        ],
      ),
    );
  }
}

class PickOption<T> {
  const PickOption(this.value, this.label, {this.icon, this.color, this.detail});
  final T value;
  final String label;
  final VIcon? icon;
  final Color? color;
  final String? detail;
}

Future<Picked<T>?> pickOption<T>(
  BuildContext context, {
  required String title,
  required List<PickOption<T>> options,
  T? selected,
}) => showVSheet(
  context,
  builder: (context) => VSheet(
    title: title,
    child: Column(
      children: [
        for (final option in options)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _OptionTile(
              option: option,
              selected: option.value == selected,
              onTap: () => Navigator.of(context).pop(Picked<T>(option.value)),
            ),
          ),
      ],
    ),
  ),
);

/// Picks any number of [options], but no more than [most]. Returns null if the
/// user backed out.
Future<Set<T>?> pickOptions<T>(
  BuildContext context, {
  required String title,
  required List<PickOption<T>> options,
  required Set<T> selected,
  required int most,
}) => showVSheet(
  context,
  builder: (context) =>
      _OptionsSheet(title: title, options: options, selected: selected, most: most),
);

class _OptionsSheet<T> extends StatefulWidget {
  const _OptionsSheet({
    required this.title,
    required this.options,
    required this.selected,
    required this.most,
  });

  final String title;
  final List<PickOption<T>> options;
  final Set<T> selected;
  final int most;

  @override
  State<_OptionsSheet<T>> createState() => _OptionsSheetState<T>();
}

class _OptionsSheetState<T> extends State<_OptionsSheet<T>> {
  late final _picked = {...widget.selected};

  @override
  Widget build(BuildContext context) {
    final full = _picked.length >= widget.most;
    return VSheet(
      title: widget.title,
      footer: VButton(
        label: context.l10n.commonDone,
        expand: true,
        onTap: () => Navigator.of(context).pop(_picked),
      ),
      child: Column(
        children: [
          for (final option in widget.options)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Opacity(
                opacity: full && !_picked.contains(option.value) ? 0.45 : 1,
                child: _OptionTile(
                  option: option,
                  selected: _picked.contains(option.value),
                  onTap: full && !_picked.contains(option.value)
                      ? null
                      : () => setState(() {
                          if (!_picked.remove(option.value)) _picked.add(option.value);
                        }),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _OptionTile<T> extends StatelessWidget {
  const _OptionTile({required this.option, required this.selected, required this.onTap});

  final PickOption<T> option;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Pressable(
      onTap: onTap,
      selected: selected,
      child: GlassPanel(
        radius: 20,
        shadow: false,
        tint: selected ? colors.aura.end : null,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            if (option.icon != null) ...[
              VIconView(option.icon!, size: 21, color: option.color ?? colors.inkSoft),
              const SizedBox(width: 13),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(option.label, style: context.text.bodyStrong),
                  if (option.detail != null) Text(option.detail!, style: context.text.caption),
                ],
              ),
            ),
            if (selected) VIconView(VIcon.check, size: 20, color: colors.accent),
          ],
        ),
      ),
    );
  }
}

class HuePicker extends StatelessWidget {
  const HuePicker({super.key, required this.value, required this.onChanged});

  final Hue? value;
  final ValueChanged<Hue> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final hue in Hue.values)
          Flexible(
            child: Pressable(
              onTap: () => onChanged(hue),
              selected: hue == value,
              semanticLabel: hueLabel(context.l10n, hue),
              excludeChildSemantics: true,
              scale: 0.86,
              child: SizedBox(
                height: touchSize,
                child: AnimatedContainer(
                  duration: Motion.quick,
                  width: 38,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: hue == value ? colors.ink : const Color(0x00000000),
                      width: 2,
                    ),
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: colors.hue(hue), shape: BoxShape.circle),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

String hueLabel(AppLocalizations l10n, Hue hue) => switch (hue) {
  Hue.dawn => l10n.hueDawn,
  Hue.tide => l10n.hueTide,
  Hue.gold => l10n.hueGold,
  Hue.sky => l10n.hueSky,
  Hue.leaf => l10n.hueLeaf,
  Hue.rose => l10n.hueRose,
  Hue.iris => l10n.hueIris,
  Hue.clay => l10n.hueClay,
};

class IconPicker extends StatelessWidget {
  const IconPicker({
    super.key,
    required this.value,
    required this.color,
    required this.onChanged,
  });

  final VIcon value;
  final Color color;
  final ValueChanged<VIcon> onChanged;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final (index, icon) in VIcon.choices.indexed)
        Pressable(
          onTap: () => onChanged(icon),
          selected: icon == value,
          semanticLabel: context.l10n.pickerIconNumber(index + 1),
          excludeChildSemantics: true,
          scale: 0.88,
          child: GlassPanel(
            radius: 15,
            shadow: false,
            strong: icon == value,
            tint: icon == value ? color : null,
            padding: const EdgeInsets.all((touchSize - 21) / 2),
            child: VIconView(
              icon,
              size: 21,
              color: icon == value ? context.colors.ink : context.colors.inkSoft,
            ),
          ),
        ),
    ],
  );
}
