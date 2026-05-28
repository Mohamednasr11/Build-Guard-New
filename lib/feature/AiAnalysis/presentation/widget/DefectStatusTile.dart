import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DefectStatusTile extends StatefulWidget {
  final String title;
  final String statusText;
  final Color statusColor;
  final int locationCount;
  final double areaPercentage;
  final bool requiresClosure;

  const DefectStatusTile({
    super.key,
    required this.title,
    required this.statusText,
    required this.statusColor,
    this.locationCount = 1,
    this.areaPercentage = 0.0,
    this.requiresClosure = false,
  });

  @override
  State<DefectStatusTile> createState() => _DefectStatusTileState();
}

class _DefectStatusTileState extends State<DefectStatusTile> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: widget.statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: widget.statusColor, width: 1),
                        ),
                        child: Text(
                          widget.statusText,
                          style: TextStyle(
                            color: widget.statusColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        _isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.black54,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded)
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildDetailItem(
                    "assets/icon/location_picker_screen.svg", // Using a placeholder or existing icon
                    "Found in",
                    "${widget.locationCount} location",
                  ),
                  _buildDetailItem(
                    "assets/icon/Covarge.svg",
                    "Damaged Area",
                    "${widget.areaPercentage.toStringAsFixed(1)}%",
                  ),
                  _buildDetailItem(
                    "assets/icon/ep_warning.svg",
                    "Required Closure",
                    widget.requiresClosure ? "Yes" : "No",
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String iconPath, String label, String value) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F9FB),
            borderRadius: BorderRadius.circular(8),
          ),
          child: iconPath.endsWith('.svg') 
            ? SvgPicture.asset(iconPath, width: 20, height: 20, colorFilter: const ColorFilter.mode(Color(0xFF013958), BlendMode.srcIn))
            : Icon(Icons.location_on, size: 20, color: const Color(0xFF013958)),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 10, color: Colors.grey),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF013958)),
        ),
      ],
    );
  }
}
