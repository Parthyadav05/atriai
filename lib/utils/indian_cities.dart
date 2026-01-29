class IndianCity {
  final String name;
  final String state;
  final double latitude;
  final double longitude;

  const IndianCity({
    required this.name,
    required this.state,
    required this.latitude,
    required this.longitude,
  });

  String get displayName => '$name, $state';
}

class IndianCities {
  static const List<IndianCity> cities = [
    // Metro Cities
    IndianCity(name: 'Mumbai', state: 'Maharashtra', latitude: 19.0760, longitude: 72.8777),
    IndianCity(name: 'Delhi', state: 'Delhi', latitude: 28.6139, longitude: 77.2090),
    IndianCity(name: 'Bangalore', state: 'Karnataka', latitude: 12.9716, longitude: 77.5946),
    IndianCity(name: 'Hyderabad', state: 'Telangana', latitude: 17.3850, longitude: 78.4867),
    IndianCity(name: 'Chennai', state: 'Tamil Nadu', latitude: 13.0827, longitude: 80.2707),
    IndianCity(name: 'Kolkata', state: 'West Bengal', latitude: 22.5726, longitude: 88.3639),
    IndianCity(name: 'Pune', state: 'Maharashtra', latitude: 18.5204, longitude: 73.8567),
    IndianCity(name: 'Ahmedabad', state: 'Gujarat', latitude: 23.0225, longitude: 72.5714),

    // Major Cities - North India
    IndianCity(name: 'Jaipur', state: 'Rajasthan', latitude: 26.9124, longitude: 75.7873),
    IndianCity(name: 'Lucknow', state: 'Uttar Pradesh', latitude: 26.8467, longitude: 80.9462),
    IndianCity(name: 'Kanpur', state: 'Uttar Pradesh', latitude: 26.4499, longitude: 80.3319),
    IndianCity(name: 'Varanasi', state: 'Uttar Pradesh', latitude: 25.3176, longitude: 82.9739),
    IndianCity(name: 'Agra', state: 'Uttar Pradesh', latitude: 27.1767, longitude: 78.0081),
    IndianCity(name: 'Allahabad', state: 'Uttar Pradesh', latitude: 25.4358, longitude: 81.8463),
    IndianCity(name: 'Noida', state: 'Uttar Pradesh', latitude: 28.5355, longitude: 77.3910),
    IndianCity(name: 'Ghaziabad', state: 'Uttar Pradesh', latitude: 28.6692, longitude: 77.4538),
    IndianCity(name: 'Meerut', state: 'Uttar Pradesh', latitude: 28.9845, longitude: 77.7064),
    IndianCity(name: 'Chandigarh', state: 'Chandigarh', latitude: 30.7333, longitude: 76.7794),
    IndianCity(name: 'Amritsar', state: 'Punjab', latitude: 31.6340, longitude: 74.8723),
    IndianCity(name: 'Ludhiana', state: 'Punjab', latitude: 30.9010, longitude: 75.8573),
    IndianCity(name: 'Jalandhar', state: 'Punjab', latitude: 31.3260, longitude: 75.5762),
    IndianCity(name: 'Dehradun', state: 'Uttarakhand', latitude: 30.3165, longitude: 78.0322),
    IndianCity(name: 'Haridwar', state: 'Uttarakhand', latitude: 29.9457, longitude: 78.1642),
    IndianCity(name: 'Shimla', state: 'Himachal Pradesh', latitude: 31.1048, longitude: 77.1734),
    IndianCity(name: 'Jammu', state: 'Jammu & Kashmir', latitude: 32.7266, longitude: 74.8570),
    IndianCity(name: 'Srinagar', state: 'Jammu & Kashmir', latitude: 34.0837, longitude: 74.7973),

    // Major Cities - West India
    IndianCity(name: 'Surat', state: 'Gujarat', latitude: 21.1702, longitude: 72.8311),
    IndianCity(name: 'Vadodara', state: 'Gujarat', latitude: 22.3072, longitude: 73.1812),
    IndianCity(name: 'Rajkot', state: 'Gujarat', latitude: 22.3039, longitude: 70.8022),
    IndianCity(name: 'Gandhinagar', state: 'Gujarat', latitude: 23.2156, longitude: 72.6369),
    IndianCity(name: 'Nagpur', state: 'Maharashtra', latitude: 21.1458, longitude: 79.0882),
    IndianCity(name: 'Nashik', state: 'Maharashtra', latitude: 19.9975, longitude: 73.7898),
    IndianCity(name: 'Thane', state: 'Maharashtra', latitude: 19.2183, longitude: 72.9781),
    IndianCity(name: 'Aurangabad', state: 'Maharashtra', latitude: 19.8762, longitude: 75.3433),
    IndianCity(name: 'Indore', state: 'Madhya Pradesh', latitude: 22.7196, longitude: 75.8577),
    IndianCity(name: 'Bhopal', state: 'Madhya Pradesh', latitude: 23.2599, longitude: 77.4126),
    IndianCity(name: 'Gwalior', state: 'Madhya Pradesh', latitude: 26.2183, longitude: 78.1828),
    IndianCity(name: 'Jabalpur', state: 'Madhya Pradesh', latitude: 23.1815, longitude: 79.9864),
    IndianCity(name: 'Udaipur', state: 'Rajasthan', latitude: 24.5854, longitude: 73.7125),
    IndianCity(name: 'Jodhpur', state: 'Rajasthan', latitude: 26.2389, longitude: 73.0243),
    IndianCity(name: 'Kota', state: 'Rajasthan', latitude: 25.2138, longitude: 75.8648),
    IndianCity(name: 'Ajmer', state: 'Rajasthan', latitude: 26.4499, longitude: 74.6399),
    IndianCity(name: 'Bikaner', state: 'Rajasthan', latitude: 28.0229, longitude: 73.3119),
    IndianCity(name: 'Goa', state: 'Goa', latitude: 15.2993, longitude: 74.1240),

    // Major Cities - South India
    IndianCity(name: 'Coimbatore', state: 'Tamil Nadu', latitude: 11.0168, longitude: 76.9558),
    IndianCity(name: 'Madurai', state: 'Tamil Nadu', latitude: 9.9252, longitude: 78.1198),
    IndianCity(name: 'Tiruchirappalli', state: 'Tamil Nadu', latitude: 10.7905, longitude: 78.7047),
    IndianCity(name: 'Salem', state: 'Tamil Nadu', latitude: 11.6643, longitude: 78.1460),
    IndianCity(name: 'Tiruppur', state: 'Tamil Nadu', latitude: 11.1085, longitude: 77.3411),
    IndianCity(name: 'Kochi', state: 'Kerala', latitude: 9.9312, longitude: 76.2673),
    IndianCity(name: 'Thiruvananthapuram', state: 'Kerala', latitude: 8.5241, longitude: 76.9366),
    IndianCity(name: 'Kozhikode', state: 'Kerala', latitude: 11.2588, longitude: 75.7804),
    IndianCity(name: 'Thrissur', state: 'Kerala', latitude: 10.5276, longitude: 76.2144),
    IndianCity(name: 'Visakhapatnam', state: 'Andhra Pradesh', latitude: 17.6868, longitude: 83.2185),
    IndianCity(name: 'Vijayawada', state: 'Andhra Pradesh', latitude: 16.5062, longitude: 80.6480),
    IndianCity(name: 'Tirupati', state: 'Andhra Pradesh', latitude: 13.6288, longitude: 79.4192),
    IndianCity(name: 'Guntur', state: 'Andhra Pradesh', latitude: 16.3067, longitude: 80.4365),
    IndianCity(name: 'Mysore', state: 'Karnataka', latitude: 12.2958, longitude: 76.6394),
    IndianCity(name: 'Mangalore', state: 'Karnataka', latitude: 12.9141, longitude: 74.8560),
    IndianCity(name: 'Hubli', state: 'Karnataka', latitude: 15.3647, longitude: 75.1240),
    IndianCity(name: 'Belgaum', state: 'Karnataka', latitude: 15.8497, longitude: 74.4977),
    IndianCity(name: 'Warangal', state: 'Telangana', latitude: 17.9784, longitude: 79.5941),
    IndianCity(name: 'Nizamabad', state: 'Telangana', latitude: 18.6725, longitude: 78.0940),
    IndianCity(name: 'Karimnagar', state: 'Telangana', latitude: 18.4386, longitude: 79.1288),

    // Major Cities - East India
    IndianCity(name: 'Patna', state: 'Bihar', latitude: 25.5941, longitude: 85.1376),
    IndianCity(name: 'Gaya', state: 'Bihar', latitude: 24.7955, longitude: 85.0002),
    IndianCity(name: 'Muzaffarpur', state: 'Bihar', latitude: 26.1209, longitude: 85.3647),
    IndianCity(name: 'Ranchi', state: 'Jharkhand', latitude: 23.3441, longitude: 85.3096),
    IndianCity(name: 'Jamshedpur', state: 'Jharkhand', latitude: 22.8046, longitude: 86.2029),
    IndianCity(name: 'Dhanbad', state: 'Jharkhand', latitude: 23.7957, longitude: 86.4304),
    IndianCity(name: 'Bhubaneswar', state: 'Odisha', latitude: 20.2961, longitude: 85.8245),
    IndianCity(name: 'Cuttack', state: 'Odisha', latitude: 20.4625, longitude: 85.8830),
    IndianCity(name: 'Rourkela', state: 'Odisha', latitude: 22.2604, longitude: 84.8536),
    IndianCity(name: 'Howrah', state: 'West Bengal', latitude: 22.5958, longitude: 88.2636),
    IndianCity(name: 'Durgapur', state: 'West Bengal', latitude: 23.5204, longitude: 87.3119),
    IndianCity(name: 'Asansol', state: 'West Bengal', latitude: 23.6739, longitude: 86.9524),
    IndianCity(name: 'Siliguri', state: 'West Bengal', latitude: 26.7271, longitude: 88.3953),

    // North East
    IndianCity(name: 'Guwahati', state: 'Assam', latitude: 26.1445, longitude: 91.7362),
    IndianCity(name: 'Imphal', state: 'Manipur', latitude: 24.8170, longitude: 93.9368),
    IndianCity(name: 'Shillong', state: 'Meghalaya', latitude: 25.5788, longitude: 91.8933),
    IndianCity(name: 'Aizawl', state: 'Mizoram', latitude: 23.7271, longitude: 92.7176),
    IndianCity(name: 'Agartala', state: 'Tripura', latitude: 23.8315, longitude: 91.2868),
    IndianCity(name: 'Gangtok', state: 'Sikkim', latitude: 27.3389, longitude: 88.6065),
    IndianCity(name: 'Itanagar', state: 'Arunachal Pradesh', latitude: 27.0844, longitude: 93.6053),
    IndianCity(name: 'Kohima', state: 'Nagaland', latitude: 25.6751, longitude: 94.1086),
    IndianCity(name: 'Dibrugarh', state: 'Assam', latitude: 27.4728, longitude: 94.9120),

    // Central India
    IndianCity(name: 'Raipur', state: 'Chhattisgarh', latitude: 21.2514, longitude: 81.6296),
    IndianCity(name: 'Bilaspur', state: 'Chhattisgarh', latitude: 22.0797, longitude: 82.1391),
  ];

  static List<IndianCity> searchCities(String query) {
    if (query.isEmpty) return cities;
    final lowerQuery = query.toLowerCase();
    return cities.where((city) =>
      city.name.toLowerCase().contains(lowerQuery) ||
      city.state.toLowerCase().contains(lowerQuery)
    ).toList();
  }
}
