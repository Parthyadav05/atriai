import 'dart:convert';
import 'package:http/http.dart' as http;

class GeocodingService {
  // Using Nominatim (OpenStreetMap) - FREE, no API key needed
  static const String _baseUrl = 'https://nominatim.openstreetmap.org';

  // Search for places by name
  static Future<List<LocationResult>> searchPlaces(String query) async {
    if (query.length < 2) return [];

    try {
      final uri = Uri.parse('$_baseUrl/search').replace(
        queryParameters: {
          'q': query,
          'format': 'json',
          'limit': '10',
          'countrycodes': 'in', // Limit to India
          'addressdetails': '1',
        },
      );

      final response = await http.get(
        uri,
        headers: {
          'User-Agent': 'KundaliApp/1.0', // Required by Nominatim
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((item) => LocationResult.fromNominatim(item)).toList();
      }
    } catch (e) {
      print('Geocoding error: $e');
    }

    return [];
  }

  // Get place details by coordinates (reverse geocoding)
  static Future<LocationResult?> getPlaceFromCoordinates(double lat, double lon) async {
    try {
      final uri = Uri.parse('$_baseUrl/reverse').replace(
        queryParameters: {
          'lat': lat.toString(),
          'lon': lon.toString(),
          'format': 'json',
          'addressdetails': '1',
        },
      );

      final response = await http.get(
        uri,
        headers: {
          'User-Agent': 'KundaliApp/1.0',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return LocationResult.fromNominatim(data);
      }
    } catch (e) {
      print('Reverse geocoding error: $e');
    }

    return null;
  }
}

class LocationResult {
  final String displayName;
  final String city;
  final String state;
  final String country;
  final double latitude;
  final double longitude;

  LocationResult({
    required this.displayName,
    required this.city,
    required this.state,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

  factory LocationResult.fromNominatim(Map<String, dynamic> json) {
    final address = json['address'] ?? {};

    String city = address['city'] ??
        address['town'] ??
        address['village'] ??
        address['district'] ??
        address['county'] ??
        '';

    String state = address['state'] ?? address['region'] ?? '';

    return LocationResult(
      displayName: json['display_name'] ?? '',
      city: city,
      state: state,
      country: address['country'] ?? 'India',
      latitude: double.tryParse(json['lat']?.toString() ?? '0') ?? 0.0,
      longitude: double.tryParse(json['lon']?.toString() ?? '0') ?? 0.0,
    );
  }

  String get shortName {
    if (city.isNotEmpty && state.isNotEmpty) {
      return '$city, $state';
    } else if (city.isNotEmpty) {
      return city;
    } else if (state.isNotEmpty) {
      return state;
    }
    return displayName.split(',').take(2).join(',');
  }
}
