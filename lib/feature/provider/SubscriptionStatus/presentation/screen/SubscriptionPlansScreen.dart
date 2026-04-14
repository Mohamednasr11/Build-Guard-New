import 'package:build_guard/feature/provider/SubscriptionStatus/presentation/screen/CheckoutScreen.dart';
import 'package:flutter/material.dart';

class SubscriptionPlansScreen extends StatelessWidget {
  const SubscriptionPlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFE5E5E5,
      ), // نفس لون الخلفية الرمادي في الصورة
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          children: [
            Text(
              "Subscription Plans",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              "Choose the perfect plan for you",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          // 1. Starter Plan (Free)
          const PlanCard(
            title: "Starter",
            subtitle: "Perfect for getting started",
            price: "Free",
            priceSuffix: "/ Forever",
            icon: Icons.rocket_launch_outlined,
            features: [
              PlanFeature("Up to 5 Tasks per month", true),
              PlanFeature("Basic Reporting Tools", true),
              PlanFeature("Email Support", true),
              PlanFeature("Priority Job Access", false),
              PlanFeature("Advanced Reporting Tools", false),
              PlanFeature("Direct Support", false),
              PlanFeature("Custom Integrations", false),
            ],
            buttonText: "Downgrade to Free",
            isPopular: false,
          ),

          const SizedBox(height: 20),

          // 2. Professional Plan (Current)
          const PlanCard(
            title: "Professional",
            subtitle: "For professional inspectors",
            price: "\$49",
            priceSuffix: "/ per month",
            icon: Icons.workspace_premium_outlined,
            bgColor: Color(0xFF003D5B), // الكحلي الغامق
            textColor: Colors.white,
            features: [
              PlanFeature("Up to 20 Tasks per month", true, isWhite: true),
              PlanFeature("Priority Job Access", true, isWhite: true),
              PlanFeature("Advanced Reporting Tools", true, isWhite: true),
              PlanFeature("Direct Support", true, isWhite: true),
              PlanFeature("Team Collaboration (up to 5)", true, isWhite: true),
              PlanFeature("Custom Branding", true, isWhite: true),
              PlanFeature("Custom Integrations", false, isWhite: true),
            ],
            buttonText: "Current Plan",
            isPopular: true, // عشان يظهر الـ Badge
          ),

          const SizedBox(height: 20),

          // 3. Enterprise Plan
          PlanCard(
            title: "Enterprise",
            subtitle: "Unlimited everything",
            price: "\$149",
            priceSuffix: "/ per month",
            icon: Icons.business_outlined,
            bgColor: const Color(0xFFE8E1CC), // لون ذهبي فاتح للخلفية
            accentColor: const Color(0xFFD4AF37), // لون النص الذهبي
            features: const [
              PlanFeature("Unlimited Tasks", true, isGold: true),
              PlanFeature("Priority Job Access", true, isGold: true),
              PlanFeature("Advanced Reporting Tools", true, isGold: true),
              PlanFeature("Direct Support (24/7)", true, isGold: true),
              PlanFeature("Team Collaboration (Unlimited)", true, isGold: true),
              PlanFeature("Custom Branding", true, isGold: true),
              PlanFeature("Custom Integrations", true, isGold: true),
            ],
            buttonText: "Upgrade to Enterprise",
            isPopular: false,
            buttonBgColor: const Color(0xFFD4AF37),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CheckoutScreen()),
              );
            },
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

// --- الكومبوننت الخاص بالكارت (Clean Code) ---

class PlanCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;
  final String priceSuffix;
  final IconData icon;
  final List<PlanFeature> features;
  final String buttonText;
  final bool isPopular;
  final Color bgColor;
  final Color textColor;
  final Color? accentColor;
  final Color? buttonBgColor;
  final VoidCallback? onPressed;

  const PlanCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.priceSuffix,
    required this.icon,
    required this.features,
    required this.buttonText,
    this.isPopular = false,
    this.bgColor = Colors.white,
    this.textColor = Colors.black,
    this.accentColor,
    this.buttonBgColor,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: textColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      icon,
                      color: accentColor ?? textColor,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: textColor.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    price,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: accentColor ?? textColor,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 5, left: 4),
                    child: Text(
                      priceSuffix,
                      style: TextStyle(
                        fontSize: 14,
                        color: textColor.withOpacity(0.6),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ...features,
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPressed ?? () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonBgColor ?? Colors.transparent,
                    foregroundColor: buttonBgColor != null
                        ? Colors.white
                        : textColor,
                    elevation: 0,
                    side: buttonBgColor == null
                        ? BorderSide(color: textColor.withOpacity(0.2))
                        : BorderSide.none,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    buttonText,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (isPopular)
          Positioned(
            top: -12,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
                ),
                child: const Text(
                  "MOST POPULAR",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class PlanFeature extends StatelessWidget {
  final String text;
  final bool isAvailable;
  final bool isWhite;
  final bool isGold;

  const PlanFeature(
    this.text,
    this.isAvailable, {
    super.key,
    this.isWhite = false,
    this.isGold = false,
  });

  @override
  Widget build(BuildContext context) {
    Color iconColor = isAvailable
        ? (isGold
              ? const Color(0xFFD4AF37)
              : (isWhite ? Colors.tealAccent : Colors.green))
        : Colors.grey;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(
            isAvailable ? Icons.check_circle : Icons.cancel_outlined,
            size: 18,
            color: iconColor,
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: TextStyle(
              fontSize: 13,
              color: isAvailable
                  ? (isWhite ? Colors.white : Colors.black87)
                  : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
