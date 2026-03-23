import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../viewmodel/location_result_model.dart';

class ReusableLocationPicker extends StatefulWidget {
  final String googleMapsApiKey;
  final LatLng initialLocation;

  const ReusableLocationPicker({
    super.key,
    required this.googleMapsApiKey,
    this.initialLocation = const LatLng(30.0444, 31.2357), // Default Cairo
  });

  @override
  State<ReusableLocationPicker> createState() => _ReusableLocationPickerState();
}

class _ReusableLocationPickerState extends State<ReusableLocationPicker> {
  // ─── Controllers ──────────────────────────────────────────
  late GoogleMapController _mapController;
  final TextEditingController _searchController = TextEditingController();

  // ─── State ───────────────────────────────────────────────
  LatLng? _pickedLocation;
  String _address = "Picking location...";
  bool _isAddressLoading = false;
  bool _isMapLoading = true;

  @override
  void initState() {
    super.initState();
    _pickedLocation = widget.initialLocation;
    _determineCurrentLocation();
  }

  // ─── Logic Methods ───────────────────────────────────────

  // جلب موقع المستخدم الحالي عند فتح الشاشة
  Future<void> _determineCurrentLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      Position position = await Geolocator.getCurrentPosition();
      _moveToLocation(LatLng(position.latitude, position.longitude));
    } catch (e) {
      _getAddress(_pickedLocation!); // Use initial location if failed
    }
  }

  // تحويل الإحداثيات لعنوان نصي
  Future<void> _getAddress(LatLng location) async {
    if (!mounted) return;
    setState(() => _isAddressLoading = true);

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        setState(() {
          _address = "${place.street}, ${place.locality}, ${place.administrativeArea}";
          _searchController.text = _address;
        });
      }
    } catch (e) {
      setState(() => _address = "Unknown Location");
    } finally {
      setState(() => _isAddressLoading = false);
    }
  }

  // البحث عن مكان نصي وتحريك الخريطة إليه
  Future<void> _searchPlace() async {
    if (_searchController.text.isEmpty) return;

    try {
      List<Location> locations = await locationFromAddress(_searchController.text);
      if (locations.isNotEmpty) {
        _moveToLocation(LatLng(locations.first.latitude, locations.first.longitude));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Location not found")),
      );
    }
  }

  void _moveToLocation(LatLng location) {
    _mapController.animateCamera(CameraUpdate.newLatLngZoom(location, 16));
    setState(() {
      _pickedLocation = location;
      _isMapLoading = false;
    });
  }

  String _generateStaticMapUrl(LatLng location) {
    return "https://maps.googleapis.com/maps/api/staticmap?center=${location.latitude},${location.longitude}&zoom=16&size=600x300&markers=color:red%7C${location.latitude},${location.longitude}&key=${widget.googleMapsApiKey}";
  }

  // ─── Build UI ────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Map
          GoogleMap(
            initialCameraPosition: CameraPosition(target: _pickedLocation!, zoom: 15),
            onMapCreated: (controller) => _mapController = controller,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            onCameraMove: (position) {
              _pickedLocation = position.target;
            },
            onCameraIdle: () {
              _getAddress(_pickedLocation!);
            },
          ),

          // 2. Fixed Center Pin
          Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 35),
              child: Icon(Icons.location_on, color: Theme.of(context).primaryColor, size: 45),
            ),
          ),

          // 3. Search Bar
          _buildSearchBar(),

          // 4. Bottom Info Card
          _buildBottomCard(),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10)],
          ),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: "Search location...",
              border: InputBorder.none,
              suffixIcon: IconButton(
                icon: const Icon(Icons.search),
                onPressed: _searchPlace,
              ),
              prefixIcon: const Icon(Icons.location_searching_rounded),
            ),
            onSubmitted: (_) => _searchPlace(),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomCard() {
    return Positioned(
      bottom: 20, left: 16, right: 16,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 10,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Selected Location", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 8),
              Text(
                _isAddressLoading ? "Loading address..." : _address,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                maxLines: 2,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: _isAddressLoading ? null : () {
                    final result = LocationResult(
                      latitude: _pickedLocation!.latitude,
                      longitude: _pickedLocation!.longitude,
                      address: _address,
                      staticMapUrl: _generateStaticMapUrl(_pickedLocation!),
                    );
                    Navigator.pop(context, {
                      'latitude': result.latitude,
                      'longitude': result.longitude,
                      'address': result.address,
                      'url': result.staticMapUrl,
                    });
                  },
                  child: const Text("Confirm Location"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}