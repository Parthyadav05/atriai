class Planet {
  final String name;
  final String abbreviation;
  final int sign; // 1-12 (Aries to Pisces)
  final int house; // 1-12
  final double degree;
  final bool isRetrograde;

  Planet({
    required this.name,
    required this.abbreviation,
    required this.sign,
    required this.house,
    required this.degree,
    this.isRetrograde = false,
  });

  factory Planet.fromJson(Map<String, dynamic> json, int ascendantSign) {
    final signNum = json['sign'] as int? ?? 1;
    // Calculate house based on sign and ascendant
    int house = ((signNum - ascendantSign) % 12) + 1;
    if (house <= 0) house += 12;

    return Planet(
      name: json['name'] as String? ?? '',
      abbreviation: _getAbbreviation(json['name'] as String? ?? ''),
      sign: signNum,
      house: house,
      degree: (json['signDegree'] as num?)?.toDouble() ??
              (json['degree'] as num?)?.toDouble() ?? 0.0,
      isRetrograde: json['isRetrograde'] as bool? ?? false,
    );
  }

  static String _getAbbreviation(String name) {
    final abbrevMap = {
      'Sun': 'Su',
      'Moon': 'Mo',
      'Mars': 'Ma',
      'Mercury': 'Me',
      'Jupiter': 'Ju',
      'Venus': 'Ve',
      'Saturn': 'Sa',
      'Rahu': 'Ra',
      'Ketu': 'Ke',
      'Ascendant': 'As',
    };
    return abbrevMap[name] ?? name.substring(0, 2);
  }
}

class KundaliData {
  final int ascendantSign; // 1-12
  final double ascendantDegree;
  final List<Planet> planets;
  final Map<int, int> houseToSign; // House number -> Sign number

  KundaliData({
    required this.ascendantSign,
    required this.ascendantDegree,
    required this.planets,
    required this.houseToSign,
  });

  factory KundaliData.fromProkeralaResponse(Map<String, dynamic> json) {
    // Parse ascendant
    final chartInfo = json['chart_info'] ?? json['chartInfo'] ?? {};
    final ascendant = chartInfo['ascendant'] ?? {};
    final ascendantSign = ascendant['sign'] as int? ?? 1;
    final ascendantDegree = (ascendant['degree'] as num?)?.toDouble() ?? 0.0;

    // Build house to sign mapping
    // In Vedic astrology, ascendant sign becomes house 1
    Map<int, int> houseToSign = {};
    for (int i = 0; i < 12; i++) {
      int house = i + 1;
      int sign = ((ascendantSign - 1 + i) % 12) + 1;
      houseToSign[house] = sign;
    }

    // Parse planets
    final planetList = json['planet_position'] ?? json['planetPosition'] ?? [];
    List<Planet> planets = [];
    for (var p in planetList) {
      if (p['name'] != 'Ascendant') {
        planets.add(Planet.fromJson(p, ascendantSign));
      }
    }

    return KundaliData(
      ascendantSign: ascendantSign,
      ascendantDegree: ascendantDegree,
      planets: planets,
      houseToSign: houseToSign,
    );
  }

  // Get planets in a specific house
  List<Planet> getPlanetsInHouse(int house) {
    return planets.where((p) => p.house == house).toList();
  }

  // Get sign name for a house
  static String getSignName(int sign) {
    const signs = [
      '', 'Aries', 'Taurus', 'Gemini', 'Cancer', 'Leo', 'Virgo',
      'Libra', 'Scorpio', 'Sagittarius', 'Capricorn', 'Aquarius', 'Pisces'
    ];
    return signs[sign];
  }

  // Get sign abbreviation
  static String getSignAbbr(int sign) {
    const abbrs = [
      '', 'Ar', 'Ta', 'Ge', 'Ca', 'Le', 'Vi',
      'Li', 'Sc', 'Sg', 'Cp', 'Aq', 'Pi'
    ];
    return abbrs[sign];
  }
}
