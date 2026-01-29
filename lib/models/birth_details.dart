class BirthDetails {
  final DateTime dateOfBirth;
  final int hour;
  final int minute;
  final double latitude;
  final double longitude;

  BirthDetails({
    required this.dateOfBirth,
    required this.hour,
    required this.minute,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toApiParams() {
    return {
      'datetime': '${dateOfBirth.year}-${dateOfBirth.month.toString().padLeft(2, '0')}-${dateOfBirth.day.toString().padLeft(2, '0')}T${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}:00+05:30',
      'coordinates': '$latitude,$longitude',
      'ayanamsa': 1, // Lahiri ayanamsa (most commonly used in India)
    };
  }
}
