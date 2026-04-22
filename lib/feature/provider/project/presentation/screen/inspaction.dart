import 'package:flutter/material.dart';

class VillaInspectionScreen extends StatefulWidget {
  const VillaInspectionScreen({super.key});

  @override
  State<VillaInspectionScreen> createState() => _VillaInspectionScreenState();
}

class _VillaInspectionScreenState extends State<VillaInspectionScreen> {
  String _selectedCrackType = 'Edge Crack';
  String _selectedCrackWidth = '3 mm';
  RiskLevel _selectedRisk = RiskLevel.critical;
  final List<String?> _photos = [null]; // null = placeholder image slot

  final List<String> _crackTypes = [
    'Edge Crack',
    'Hairline Crack',
    'Structural Crack',
    'Corner Crack',
  ];

  final List<String> _crackWidths = ['1 mm', '2 mm', '3 mm', '5 mm', '10 mm'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStepProgress(),
                    const SizedBox(height: 24),
                    _buildSectionTitle('Visual Evidence'),
                    const SizedBox(height: 12),
                    _buildPhotoRow(),
                    const SizedBox(height: 24),
                    _buildSectionTitle('Damage Assessment'),
                    const SizedBox(height: 12),
                    _buildDamageAssessment(),
                    const SizedBox(height: 24),
                    _buildSectionTitle('Risk Level Selector'),
                    const SizedBox(height: 12),
                    _buildRiskSelector(),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            _buildBottomButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {},
            child: const Icon(
              Icons.arrow_back_ios_new,
              size: 18,
              color: Color(0xFF1B2A4A),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Villa - 45 Inspection',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B2A4A),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Step 2 : External Wall',
                  style: TextStyle(fontSize: 12, color: Color(0xFF8A94A6)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 30),
        ],
      ),
    );
  }

  Widget _buildStepProgress() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildStepDot(stepIndex: 0, isCompleted: true, isActive: false),
              _buildStepLine(isCompleted: true),
              _buildStepDot(stepIndex: 1, isCompleted: false, isActive: true),
              _buildStepLine(isCompleted: false),
              _buildStepDot(stepIndex: 2, isCompleted: false, isActive: false),
              _buildStepLine(isCompleted: false),
              _buildStepDot(stepIndex: 3, isCompleted: false, isActive: false),
            ],
          ),
          const SizedBox(height: 10),
          const Align(
            alignment: Alignment.center,
            child: Text(
              '50% Complete',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF8A94A6),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepDot({
    required int stepIndex,
    required bool isCompleted,
    required bool isActive,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCompleted
            ? const Color(0xFFE8763A)
            : isActive
            ? const Color(0xFFE8763A).withOpacity(0.15)
            : const Color(0xFFE0E4EC),
        border: isActive
            ? Border.all(color: const Color(0xFFE8763A), width: 2)
            : null,
      ),
      child: isCompleted
          ? const Icon(Icons.check, color: Colors.white, size: 16)
          : Center(
              child: Text(
                '${stepIndex + 1}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: isActive
                      ? const Color(0xFFE8763A)
                      : const Color(0xFF8A94A6),
                ),
              ),
            ),
    );
  }

  Widget _buildStepLine({required bool isCompleted}) {
    return Expanded(
      child: Container(
        height: 3,
        decoration: BoxDecoration(
          color: isCompleted
              ? const Color(0xFFE8763A)
              : const Color(0xFFE0E4EC),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: Color(0xFF1B2A4A),
      ),
    );
  }

  Widget _buildPhotoRow() {
    return SizedBox(
      height: 90,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          // Existing crack photo placeholder
          _buildExistingPhoto(),
          const SizedBox(width: 10),
          // Add Photo button
          _buildAddPhotoButton(),
        ],
      ),
    );
  }

  Widget _buildExistingPhoto() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 90,
        height: 90,
        color: const Color(0xFFCFD3D8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Simulated crack texture
            CustomPaint(painter: _CrackPainter()),
            Positioned(
              bottom: 6,
              right: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'Wall',
                  style: TextStyle(color: Colors.white, fontSize: 9),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddPhotoButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFD0D5E0),
            width: 1.5,
            style: BorderStyle.solid,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt_outlined, color: Color(0xFF8A94A6), size: 26),
            SizedBox(height: 4),
            Text(
              'Add Photo',
              style: TextStyle(
                fontSize: 10,
                color: Color(0xFF8A94A6),
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '/ AI Scan',
              style: TextStyle(
                fontSize: 10,
                color: Color(0xFF8A94A6),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDamageAssessment() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildDropdownField(
              label: 'Crack Type',
              value: _selectedCrackType,
              items: _crackTypes,
              onChanged: (val) => setState(() => _selectedCrackType = val!),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildDropdownField(
              label: 'Crack Width',
              value: _selectedCrackWidth,
              items: _crackWidths,
              onChanged: (val) => setState(() => _selectedCrackWidth = val!),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF8A94A6),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFE0E4EC)),
            borderRadius: BorderRadius.circular(10),
            color: const Color(0xFFF8F9FC),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: const Icon(
                Icons.keyboard_arrow_down,
                size: 18,
                color: Color(0xFF8A94A6),
              ),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1B2A4A),
              ),
              items: items
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRiskSelector() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildRiskButton(label: 'Safe', level: RiskLevel.safe),
          _buildRiskButton(label: 'Moderate', level: RiskLevel.moderate),
          _buildRiskButton(label: 'Critical', level: RiskLevel.critical),
        ],
      ),
    );
  }

  Widget _buildRiskButton({required String label, required RiskLevel level}) {
    final isSelected = _selectedRisk == level;
    final Color selectedColor = level == RiskLevel.safe
        ? const Color(0xFF3CA96A)
        : level == RiskLevel.moderate
        ? const Color(0xFFF4A623)
        : const Color(0xFFD93025);

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedRisk = level),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.all(4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? selectedColor : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : const Color(0xFF8A94A6),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButton() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1B2A4A),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: const Text(
            'Save & Continue',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }
}

enum RiskLevel { safe, moderate, critical }

// Simulates a cracked wall texture via CustomPaint
class _CrackPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = const Color(0xFFB0B8C1);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bg);

    final crackPaint = Paint()
      ..color = const Color(0xFF606A78)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.3, size.height * 0.1)
      ..lineTo(size.width * 0.45, size.height * 0.35)
      ..lineTo(size.width * 0.38, size.height * 0.55)
      ..lineTo(size.width * 0.5, size.height * 0.75)
      ..lineTo(size.width * 0.44, size.height * 0.95);

    final path2 = Path()
      ..moveTo(size.width * 0.45, size.height * 0.35)
      ..lineTo(size.width * 0.65, size.height * 0.45);

    canvas.drawPath(path, crackPaint);
    canvas.drawPath(path2, crackPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
