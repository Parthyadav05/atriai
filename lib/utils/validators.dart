class Validators {
  // Validate latitude (-90 to 90)
  static String? validateLatitude(String? value) {
    if (value == null || value.isEmpty) {
      return 'Latitude is required';
    }

    final lat = double.tryParse(value);
    if (lat == null) {
      return 'Please enter a valid number';
    }

    if (lat < -90 || lat > 90) {
      return 'Latitude must be between -90 and 90';
    }

    return null;
  }

  // Validate longitude (-180 to 180)
  static String? validateLongitude(String? value) {
    if (value == null || value.isEmpty) {
      return 'Longitude is required';
    }

    final lng = double.tryParse(value);
    if (lng == null) {
      return 'Please enter a valid number';
    }

    if (lng < -180 || lng > 180) {
      return 'Longitude must be between -180 and 180';
    }

    return null;
  }

  // Validate date is not empty and not in the future
  static String? validateDate(DateTime? date) {
    if (date == null) {
      return 'Date of birth is required';
    }

    if (date.isAfter(DateTime.now())) {
      return 'Date cannot be in the future';
    }

    return null;
  }

  // Validate time is not empty
  static String? validateTime(int? hour, int? minute) {
    if (hour == null || minute == null) {
      return 'Time of birth is required';
    }

    if (hour < 0 || hour > 23) {
      return 'Invalid hour';
    }

    if (minute < 0 || minute > 59) {
      return 'Invalid minute';
    }

    return null;
  }
}
