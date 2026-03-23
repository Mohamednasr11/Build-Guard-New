import 'package:build_guard/core/constant/images_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationSection extends StatelessWidget {
  final double? latitude;
  final double? longitude;
  final String? address;
  final VoidCallback onChooseLocation;

  const LocationSection({
    super.key,
    this.latitude,
    this.longitude,
    this.address,
    required this.onChooseLocation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          SizedBox(
            height: 160,
            width: double.infinity,
            child: (latitude != null && longitude != null)
                ? GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(latitude!, longitude!),
                zoom: 15,
              ),
              liteModeEnabled: true,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              markers: {
                Marker(
                  markerId: const MarkerId('pos'),
                  position: LatLng(latitude!, longitude!),
                ),
              },
            )
                : Image.asset(AppIcons.imageLocation, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Choose your location',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff013958),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        address ?? 'Ex: 25 El-Galaa st, Mansoura.',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xff797979),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: onChooseLocation,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Color(0xffEAF2FF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SvgPicture.asset(AppIcons.ediLocation),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
