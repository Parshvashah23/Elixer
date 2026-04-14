import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/neon_button.dart';
import 'payment_gateway_screen.dart';

class TopUpPlansScreen extends StatelessWidget {
  const TopUpPlansScreen({super.key});

  final List<Map<String, dynamic>> plans = const [
    {'amount': 500, 'label': 'Starter Pack', 'bonus': 0},
    {'amount': 1000, 'label': 'Popular Choice', 'bonus': 50},
    {'amount': 2500, 'label': 'Power User', 'bonus': 150},
    {'amount': 5000, 'label': 'Elite Member', 'bonus': 400},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Text("Select Plan", style: AppTheme.headlineLarge),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: plans.length,
        itemBuilder: (context, index) {
          final plan = plans[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: GlassCard(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PaymentGatewayScreen(amount: plan['amount'].toDouble()),
                  ),
                );
              },
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryGlow,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Iconsax.wallet_add_1, color: AppTheme.primary, size: 28),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(plan['label'], style: AppTheme.headlineMedium),
                        if (plan['bonus'] > 0)
                          Text("+₹${plan['bonus']} Bonus", style: AppTheme.labelSmall.copyWith(color: AppTheme.success)),
                      ],
                    ),
                  ),
                  Text(
                    "₹${plan['amount']}",
                    style: AppTheme.displaySmall.copyWith(color: AppTheme.primary),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
