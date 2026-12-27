import 'package:flutter/animation.dart';

abstract final class Space {
  static const double x1 = 4;
  static const double x2 = 8;
  static const double x3 = 12;
  static const double x4 = 16;
  static const double x5 = 20;
  static const double x6 = 24;
  static const double x8 = 32;
  static const double x10 = 40;

  /// Side margin of every screen.
  static const double gutter = 20;

  /// Widest a column of content gets on large screens.
  static const double contentWidth = 640;

  /// The same for pages that put their cards side by side, and the width of a
  /// screen from which on they do so.
  static const double wideWidth = 1120;
  static const double wideFrom = 840;
}

abstract final class Corner {
  static const double small = 12;
  static const double field = 18;
  static const double panel = 26;
  static const double sheet = 34;
}

abstract final class Motion {
  static const quick = Duration(milliseconds: 160);
  static const base = Duration(milliseconds: 280);
  static const slow = Duration(milliseconds: 480);
  static const reveal = Duration(milliseconds: 900);

  static const ease = Cubic(0.2, 0.8, 0.2, 1);
  static const spring = Cubic(0.3, 1.35, 0.5, 1);
}
