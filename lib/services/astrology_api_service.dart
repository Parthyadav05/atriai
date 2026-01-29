import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/birth_details.dart';
import '../models/kundali_data.dart';

class AstrologyApiService {
  // Prokerala API credentials
  static const String _clientId = 'e6d79954-dc14-47d0-8c11-02b5e0c9846c';
  static const String _clientSecret = 'jC2eavhtZ8lepX1D3iUiB815aC0uUfF4rIPDDHfO';
  static const String _tokenUrl = 'https://api.prokerala.com/token';
  static const String _baseUrl = 'https://api.prokerala.com/v2/astrology';

  String? _accessToken;
  DateTime? _tokenExpiry;

  Future<KundaliData> fetchKundaliData(BirthDetails birthDetails) async {
    return await _fetchFromProkerala(birthDetails);
  }

  Future<String> _getAccessToken() async {
    if (_accessToken != null && _tokenExpiry != null && DateTime.now().isBefore(_tokenExpiry!)) {
      return _accessToken!;
    }

    final response = await http.post(
      Uri.parse(_tokenUrl),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {
        'grant_type': 'client_credentials',
        'client_id': _clientId,
        'client_secret': _clientSecret,
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      _accessToken = data['access_token'];
      _tokenExpiry = DateTime.now().add(Duration(seconds: data['expires_in'] ?? 3600));
      return _accessToken!;
    } else {
      throw Exception('Auth failed: ${response.statusCode}');
    }
  }

  Future<KundaliData> _fetchFromProkerala(BirthDetails bd) async {
    final token = await _getAccessToken();

    // Format datetime as ISO 8601 with IST timezone
    final datetime = '${bd.dateOfBirth.year}-'
        '${bd.dateOfBirth.month.toString().padLeft(2, '0')}-'
        '${bd.dateOfBirth.day.toString().padLeft(2, '0')}T'
        '${bd.hour.toString().padLeft(2, '0')}:'
        '${bd.minute.toString().padLeft(2, '0')}:00+05:30';

    // Build the API URL with query parameters
    final uri = Uri.parse('$_baseUrl/planet-position').replace(
      queryParameters: {
        'datetime': datetime,
        'coordinates': '${bd.latitude},${bd.longitude}',
        'ayanamsa': '1', // Lahiri ayanamsa
      },
    );

    print('API Request URL: $uri');

    final response = await http.get(
      uri,
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );

    print('API Response Status: ${response.statusCode}');
    print('API Response Body: ${response.body}');

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      print('API Success! Parsing response...');
      return _parseProkeralaResponse(data);
    } else {
      // Check for sandbox mode limitation
      if (response.body.contains('sandbox mode')) {
        print('Prokerala Sandbox Mode: Only January 1st dates allowed in free trial');
        print('Falling back to local astronomical calculations...');
      }
      throw Exception('API Error: ${response.statusCode}');
    }
  }

  KundaliData _parseProkeralaResponse(Map<String, dynamic> json) {
    final data = json['data'] ?? json;
    int ascendantSign = 1;
    List<Planet> planets = [];

    var planetList = data['planet_positions'] ?? data['planet_position'] ?? [];

    if (planetList is List) {
      for (var p in planetList) {
        String name = p['name'] ?? '';
        if (name.toLowerCase() == 'ascendant') {
          ascendantSign = _signNameToNumber(p['rasi'] ?? p['sign'] ?? '');
          continue;
        }

        int sign = _signNameToNumber(p['rasi'] ?? p['sign'] ?? '');
        planets.add(Planet(
          name: name,
          abbreviation: _getAbbreviation(name),
          sign: sign,
          house: 1,
          degree: (p['degree'] as num?)?.toDouble() ?? 0.0,
          isRetrograde: p['is_retrograde'] ?? false,
        ));
      }
    }

    Map<int, int> houseToSign = {};
    for (int i = 0; i < 12; i++) {
      houseToSign[i + 1] = ((ascendantSign - 1 + i) % 12) + 1;
    }

    planets = planets.map((p) {
      int house = ((p.sign - ascendantSign) % 12) + 1;
      if (house <= 0) house += 12;
      return Planet(
        name: p.name, abbreviation: p.abbreviation, sign: p.sign,
        house: house, degree: p.degree, isRetrograde: p.isRetrograde,
      );
    }).toList();

    return KundaliData(
      ascendantSign: ascendantSign,
      ascendantDegree: 0.0,
      planets: planets,
      houseToSign: houseToSign,
    );
  }

  int _signNameToNumber(dynamic sign) {
    if (sign is int) return sign;
    if (sign is String) {
      const signs = {'aries': 1, 'taurus': 2, 'gemini': 3, 'cancer': 4, 'leo': 5, 'virgo': 6, 'libra': 7, 'scorpio': 8, 'sagittarius': 9, 'capricorn': 10, 'aquarius': 11, 'pisces': 12};
      return signs[sign.toLowerCase()] ?? 1;
    }
    return 1;
  }

  String _getAbbreviation(String name) {
    const abbr = {'sun': 'Su', 'moon': 'Mo', 'mars': 'Ma', 'mercury': 'Me', 'jupiter': 'Ju', 'venus': 'Ve', 'saturn': 'Sa', 'rahu': 'Ra', 'ketu': 'Ke'};
    return abbr[name.toLowerCase()] ?? name.substring(0, 2);
  }

}
