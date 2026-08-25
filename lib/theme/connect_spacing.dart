/// Connect spacing scale, per the Phase 1 identity brief:
/// 4, 8, 12, 16, 20, 24, 32, 40, 48.
///
/// Always build spacing from these tokens rather than hardcoding
/// pixel values, so rhythm stays consistent. The interface should
/// have generous breathing room — avoid cramming content together,
/// especially on small Android devices.
class ConnectSpacing {
  ConnectSpacing._();

  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space20 = 20;
  static const double space24 = 24;
  static const double space32 = 32;
  static const double space40 = 40;
  static const double space48 = 48;
}
