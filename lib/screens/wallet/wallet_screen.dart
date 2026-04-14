import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/neon_button.dart';
import '../../services/firestore_service.dart';
import 'top_up_plans_screen.dart';
import 'package:intl/intl.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestore = FirestoreService();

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
            StreamBuilder<double>(
              stream: firestore.walletBalanceStream(),
              builder: (context, snapshot) {
                final balance = snapshot.data ?? 0.0;
                return GlassCard(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      Text("Total Balance", style: AppTheme.bodyMedium),
                      const SizedBox(height: 8),
                      Text("₹${NumberFormat('#,##,##0.00').format(balance)}", style: AppTheme.displayLarge),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _QuickAction(
                            icon: Iconsax.add, 
                            label: "Top Up",
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const TopUpPlansScreen()),
                              );
                            },
                          ),
                          const SizedBox(width: 32),
                          _QuickAction(icon: Iconsax.card, label: "History"),
                        ],
                      ),
                    ],
                  ),
                );
              }
            ),
            const SizedBox(height: 32),
            
            // Recent Transactions
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Recent Transactions", style: AppTheme.headlineMedium),
            ),
            const SizedBox(height: 16),
            StreamBuilder<List<Map<String, dynamic>>>(
              stream: firestore.transactionsStream(),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Column(
                        children: [
                          Icon(Iconsax.document_text, color: AppTheme.textMuted.withOpacity(0.3), size: 48),
                          const SizedBox(height: 12),
                          Text("No transactions yet", style: AppTheme.labelSmall),
                        ],
                      ),
                    ),
                  );
                }

                final txns = snapshot.data!;
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: txns.length,
                  itemBuilder: (context, index) {
                    final txn = txns[index];
                    final isCredit = txn['type'] == 'credit';
                    final timestamp = txn['timestamp'] != null ? (txn['timestamp'] as dynamic).toDate() : DateTime.now();

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: GlassCard(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: isCredit ? AppTheme.primaryGlow : AppTheme.error.withOpacity(0.1),
                              child: Icon(
                                isCredit ? Iconsax.arrow_down_1 : Iconsax.arrow_up_2,
                                color: isCredit ? AppTheme.primary : AppTheme.error,
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(txn['description'] ?? 'Transaction', style: AppTheme.labelLarge),
                                  Text(DateFormat('dd MMM yyyy, hh:mm a').format(timestamp), style: AppTheme.labelSmall),
                                ],
                              ),
                            ),
                            Text(
                              "${isCredit ? '+' : '-'}₹${txn['amount']}",
                              style: AppTheme.labelLarge.copyWith(
                                color: isCredit ? AppTheme.success : AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }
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
  final VoidCallback? onTap;

  const _QuickAction({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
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
      ),
    );
  }
}
