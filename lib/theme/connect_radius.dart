import 'package:flutter/widgets.dart';

/// Connect corner-radius scale: small, medium, large, extraLarge —
/// moderate rounding, refined rather than bubbly. Buttons get
/// moderate rounding, cards controlled rounding, inputs comfortable
/// but not excessive rounding.
///
/// [pill] is kept as a deliberate exception to the four-step scale —
/// used ONLY for genuinely pill-shaped content (filter chips, status
/// tags), never as a general rounding choice. The brief warns against
/// "excessive rounded pills," not against pills existing at all.
class ConnectRadius {
  ConnectRadius._();

  static const double small = 8;
  static const double medium = 14;
  static const double large = 20;
  static const double extraLarge = 28;
  static const double pill = 999;

  static BorderRadius get smallRadius => BorderRadius.circular(small);
  static BorderRadius get mediumRadius => BorderRadius.circular(medium);
  static BorderRadius get largeRadius => BorderRadius.circular(large);
  static BorderRadius get extraLargeRadius => BorderRadius.circular(extraLarge);
  static BorderRadius get pillRadius => BorderRadius.circular(pill);
}
