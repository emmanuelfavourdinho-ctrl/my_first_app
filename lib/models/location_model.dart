// Connect's location hierarchy: Country → Region → Division →
/// Subdivision → Locality. Static reference data, not Firestore-backed
/// — this is fixed geographic data that doesn't change and shouldn't
/// cost a network round-trip or break offline use (see Design Bible
/// / Phase 2 §47, offline-first).
///
/// Starts with Cameroon fully modeled; the shape is generic enough to
/// add other countries later without restructuring anything that
/// already depends on it.
class ConnectLocation {
  const ConnectLocation({
    required this.country,
    this.region,
    this.division,
    this.subdivision,
    this.locality,
  });

  final String country;
  final String? region;
  final String? division;
  final String? subdivision;
  final String? locality;

  /// Human-readable label, most-specific-first — e.g. "Bamenda, Mezam,
  /// North-West, Cameroon" — falls back gracefully as fields are
  /// omitted, since not every user will set locality/subdivision.
  String get displayLabel {
    final parts = [
      locality,
      subdivision,
      division,
      region,
      country,
    ].where((p) => p != null && p.trim().isNotEmpty).toList();
    return parts.join(', ');
  }

  Map<String, dynamic> toMap() => {
    'country': country,
    'region': region,
    'division': division,
    'subdivision': subdivision,
    'locality': locality,
  };

  factory ConnectLocation.fromMap(Map<String, dynamic>? map) {
    if (map == null) {
      return const ConnectLocation(country: 'Cameroon');
    }
    return ConnectLocation(
      country: map['country'] as String? ?? 'Cameroon',
      region: map['region'] as String?,
      division: map['division'] as String?,
      subdivision: map['subdivision'] as String?,
      locality: map['locality'] as String?,
    );
  }
}

/// Cameroon's ten regions. Divisions are modeled for North-West only
/// for now (Connect's initial market, per the Phase 2 brief) — add the
/// remaining regions' divisions here as the app expands, without
/// touching [ConnectLocation] or anything that consumes it.
class CameroonLocations {
  CameroonLocations._();

  static const regions = <String>[
    'Adamawa',
    'Centre',
    'East',
    'Far North',
    'Littoral',
    'North',
    'North-West',
    'South',
    'South-West',
    'West',
  ];

  /// region -> list of divisions. Only North-West populated so far.
  static const Map<String, List<String>> divisionsByRegion = {
    'North-West': [
      'Mezam',
      'Momo',
      'Bui',
      'Boyo',
      'Donga-Mantung',
      'Menchum',
      'Ngo-Ketunjia',
    ],
  };

  /// division -> list of subdivisions. Only Mezam (Bamenda) populated —
  /// this is intentionally sparse; extend as real usage demands it
  /// rather than pre-populating data nobody's using yet.
  static const Map<String, List<String>> subdivisionsByDivision = {
    'Mezam': [
      'Bamenda I',
      'Bamenda II',
      'Bamenda III',
      'Tubah',
      'Santa',
      'Bafut',
    ],
  };

  static List<String> divisionsFor(String region) =>
      divisionsByRegion[region] ?? const [];

  static List<String> subdivisionsFor(String division) =>
      subdivisionsByDivision[division] ?? const [];
}
