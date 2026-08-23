import 'package:flutter/widgets.dart';

/// Connect corner-radius scale.
///
/// Small → inputs & compact controls. Medium → cards & contained
/// surfaces. Large → featured media modules. Pill → genuinely
/// pill-shaped content only (filters, status, tags) — never whole
/// screens or generic buttons.
class ConnectRadius {
  ConnectRadius._();

  static const double sm = 8;
  static const double md = 14;
  static const double lg = 20;
  static const double xl = 28;
  static const double pill = 999;

  static BorderRadius get smRadius => BorderRadius.circular(sm);
  static BorderRadius get mdRadius => BorderRadius.circular(md);
  static BorderRadius get lgRadius => BorderRadius.circular(lg);
  static BorderRadius get xlRadius => BorderRadius.circular(xl);
  static BorderRadius get pillRadius => BorderRadius.circular(pill);
}
