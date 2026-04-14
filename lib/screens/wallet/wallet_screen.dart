import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/neon_button.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text("My Wallet", style: AppTheme.headlineLarge),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Balance Card
            GlassCard(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  Text("Total Balance", style: AppTheme.bodyMedium),
                  const SizedBox(height: 8),
                  Text("₹1,240.50", style: AppTheme.displayLarge),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _QuickAction(icon: Iconsax.add, label: "Top Up"),
                      const SizedBox(width: 32),
                      _QuickAction(icon: Iconsax.card, label: "History"),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            
            // Recent Transactions
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Recent Transactions", style: AppTheme.headlineMedium),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 4,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GlassCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: index % 2 == 0 ? AppTheme.primaryGlow : AppTheme.error.withOpacity(0.1),
                          child: Icon(
                            index % 2 == 0 ? Iconsax.arrow_down_1 : Iconsax.arrow_up_2,
                            color: index % 2 == 0 ? AppTheme.primary : AppTheme.error,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(index % 2 == 0 ? "Wallet Topup" : "Charging Session", style: AppTheme.labelLarge),
                              Text("14 April 2026, 05:30 PM", style: AppTheme.labelSmall),
                            ],
                          ),
                        ),
                        Text(
                          index % 2 == 0 ? "+₹500.00" : "-₹84.20",
                          style: AppTheme.labelLarge.copyWith(
                            color: index % 2 == 0 ? AppTheme.success : AppTheme.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const _QuickAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.primaryGlow,
            shape: BoxShape.circle,
            border: Border.all(color: AppTheme.primary.withOpacity(0.2)),
          ),
          child: Icon(icon, color: AppTheme.primary),
        ),
        const SizedBox(height: 8),
        Text(label, style: AppTheme.labelSmall.copyWith(color: AppTheme.textSecondary)),
      ],
    );
  }
}
