class LocationResult {
  final double latitude;
  final double longitude;
  final String address;
  final String staticMapUrl;

  LocationResult({
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.staticMapUrl,
  });
}