import 'package:build_guard/feature/ChatProvider/presentation/widgets/location_action_buttons.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/location_appbar.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/location_content.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/location_error.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/location_loading.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

class LocationPickerScreen extends StatefulWidget {
  const LocationPickerScreen({super.key});

  @override
  State<LocationPickerScreen> createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends State<LocationPickerScreen> {
  Position? _currentPosition;
  Placemark?_placeMark;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw 'Location services are disabled. Please enable them.';
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw 'Location permissions are denied';
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw 'Location permissions are permanently denied';
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 100,
        ),
      );
      List<Placemark>placeMarks=await placemarkFromCoordinates(
        position.latitude, position.longitude,);
      if(placeMarks.isNotEmpty){
        _placeMark=placeMarks.first;
      }

      if (mounted) {
        setState(() {
          _currentPosition = position;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _openInGoogleMaps() async {
    if (_currentPosition == null) return;

    final lat = _currentPosition!.latitude;
    final long = _currentPosition!.longitude;

    try {
      final geoUri = Uri.parse('geo:$lat,$long?q=$lat,$long');
      if (await canLaunchUrl(geoUri)) {
        await launchUrl(geoUri);
        return;
      }

      // Method 2: Google Maps app
      final mapsUrl = Uri.parse('https://maps.google.com/?q=$lat,$long');
      if (await canLaunchUrl(mapsUrl)) {
        await launchUrl(mapsUrl, mode: LaunchMode.externalApplication);
        return;
      }

      // Method 3: Browser
      final webUrl = Uri.parse(
          'https://www.google.com/maps/search/?api=1&query=$lat,$long');
      if (await canLaunchUrl(webUrl)) {
        await launchUrl(webUrl, mode: LaunchMode.externalApplication);
        return;
      }

      throw 'Could not open maps';
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error opening maps: $e')),
        );
      }
    }
  }

  void _sendLocation() {
    if (_currentPosition == null) return;

    final lat = _currentPosition!.latitude;
    final long = _currentPosition!.longitude;

    Navigator.pop(context, {
      'latitude': lat,
      'longitude': long,
      'url': 'https://maps.google.com/?q=$lat,$long',
      'geoUrl': 'geo:$lat,$long?q=$lat,$long',
      'city': _placeMark?.locality ?? 'Dikirnis',
      'cityAr': _getArabicName(_placeMark?.locality ?? 'دكرنس'),
      'area': _placeMark?.subLocality ?? 'Al Ijara',
      'areaAr': _placeMark?.subLocality ?? 'ال إجرة',
      'country': _placeMark?.country ?? 'EG',
      'region': _placeMark?.administrativeArea ?? 'مركز دكرنس',
      'placeUrl': 'https://maps.google.com/?q=$lat,$long',

      'nameAr': _getArabicPlaceName(_placeMark),
    });
  }
  String _getArabicName(String name) {
    // لو عندك API للترجمة، استخدمها
    // حالياً هنستخدم Map بسيطة
    const arabicNames = {
      'Dikirnis': 'دكرنس',
      'Al Ijara': 'ال إجرة',
      'Cairo': 'القاهرة',
      'Giza': 'الجيزة',
    };
    return arabicNames[name] ?? name;
  }

  String _getArabicPlaceName(Placemark? place) {
    if (place == null) return 'موقع';

    // بناء اسم مكان عربي
    List<String> parts = [];
    if (place.name != null) parts.add(place.name!);
    if (place.locality != null) parts.add(place.locality!);
    if (place.administrativeArea != null) parts.add(place.administrativeArea!);

    return parts.join('، ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: LocationAppBar(onClose: () => Navigator.pop(context)),
      body: _isLoading
          ? const LocationLoadingState()
          : _errorMessage != null
          ? LocationErrorState(
        errorMessage: _errorMessage!,
        onRetry: _getCurrentLocation,
      )
          : _currentPosition != null
          ? Column(
        children: [
          LocationContent(
            onOpenMaps: _openInGoogleMaps,
          ),
          LocationActionButtons(
            onCancel: () => Navigator.pop(context),
            onSend: _sendLocation,
          ),
        ],
      )
          : const SizedBox.shrink(),
    );
  }
}