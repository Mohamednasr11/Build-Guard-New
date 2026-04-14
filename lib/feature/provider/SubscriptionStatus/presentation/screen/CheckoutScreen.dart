import 'package:build_guard/feature/provider/SubscriptionStatus/presentation/screen/SuccessScreen.dart';
import 'package:flutter/material.dart';

class CheckoutScreen extends StatefulWidget {
  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  // الحالة الخاصة باختيار طريقة الدفع
  String _selectedMethod = "Credit Card";

  // الألوان الأساسية من الديزاين
  final Color primaryNavy = const Color(0xFF003D5B);
  final Color accentGold = const Color(0xFFD4AF37);
  final Color bgGrey = const Color(0xFFF2F2F2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGrey,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Checkout & Payment",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. كارت تفاصيل الخطة (Enterprise Plan)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Enterprise Plan",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: primaryNavy,
                            ),
                          ),
                          const Text(
                            "Monthly Subscription",
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ],
                      ),
                      Text(
                        "\$149",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: accentGold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Divider(),
                  _buildFeatureRow("Unlimited Tasks & Inspections"),
                  _buildFeatureRow("24/7 Priority Support"),
                  _buildFeatureRow("Advanced Analytics Dashboard"),
                  _buildFeatureRow("Direct Support (24/7)"),
                  _buildFeatureRow("Team Collaboration (Unlimited)"),
                ],
              ),
            ),

            const SizedBox(height: 25),
            const Text(
              "Payment Method",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // 2. خيارات الدفع (Selectable)
            _buildPaymentOption(Icons.credit_card, "Credit Card"),
            _buildPaymentOption(Icons.apple, "Apple Pay"),
            _buildPaymentOption(
              Icons.account_balance_wallet_outlined,
              "Bank Transfer",
            ),

            const SizedBox(height: 25),

            // 3. خانات الفيزا (تظهر فقط عند اختيار Credit Card)
            if (_selectedMethod == "Credit Card") ...[
              const Text(
                "Card Details",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildTextField("Card Number", "1234 5678 9012 3456"),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: _buildTextField("Expiry Date", "MM/YY")),
                  const SizedBox(width: 15),
                  Expanded(child: _buildTextField("CVV", "123")),
                ],
              ),
              const SizedBox(height: 25),
            ],

            // 4. ملخص الفاتورة
            _buildSummaryRow("Subtotal", "\$149.00"),
            _buildSummaryRow("Tax", "\$0.00"),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Divider(),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Total",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "\$149.00",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: accentGold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            const Text(
              "Billed monthly, cancel anytime",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),

            const SizedBox(height: 30),

            // 5. زرار التأكيد والدفع
            ElevatedButton(
              onPressed: () {
                // هنا ممكن تضيف منطق الدفع أو التنقل لشاشة النجاح
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SuccessScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: accentGold,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 0,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lock_outline, size: 20, color: Colors.white),
                  SizedBox(width: 10),
                  Text(
                    "Confirm & Pay",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            const Center(
              child: Text(
                "Your payment information is secure and encrypted",
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // --- Widgets مساعدة للـ UI النظيف ---

  Widget _buildFeatureRow(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(Icons.check, size: 18, color: accentGold),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(IconData icon, String label) {
    bool isSelected = _selectedMethod == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = label),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.8),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? accentGold : Colors.transparent,
            width: 2,
          ),
        ),
        child: RadioListTile<String>(
          value: label,
          groupValue: _selectedMethod,
          activeColor: accentGold,
          onChanged: (val) => setState(() => _selectedMethod = val!),
          title: Row(
            children: [
              Icon(icon, color: isSelected ? primaryNavy : Colors.grey),
              const SizedBox(width: 15),
              Text(
                label,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
