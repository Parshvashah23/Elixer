import 'package:flutter/material.dart';
import '../../services/firestore_service.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestore = FirestoreService();

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Text("Transactions", style: AppTheme.headlineLarge),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: firestore.transactionsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: AppTheme.primary));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Iconsax.receipt_2, size: 64, color: AppTheme.textMuted),
                  const SizedBox(height: 16),
                  Text("No transactions yet", style: AppTheme.bodyMedium.copyWith(color: AppTheme.textMuted)),
                ],
              ),
            );
          }

          final transactions = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: transactions.length,
            itemBuilder: (context, index) {
              final tx = transactions[index];
              final amount = tx['amount'] ?? 0.0;
              final description = tx['description'] ?? 'Wallet Top-up';
              final date = (tx['timestamp'] as DateTime?) ?? DateTime.now();
              final isTopUp = amount > 0;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: GlassCard(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isTopUp ? AppTheme.success.withOpacity(0.1) : AppTheme.error.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isTopUp ? Iconsax.add : Iconsax.minus,
                          color: isTopUp ? AppTheme.success : AppTheme.error,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(description, style: AppTheme.labelLarge),
                            Text(DateFormat('dd MMM, yyyy • hh:mm a').format(date), 
                              style: AppTheme.labelSmall.copyWith(color: AppTheme.textMuted)),
                          ],
                        ),
                      ),
                      Text(
                        "${isTopUp ? '+' : '-'} ₹${amount.abs().toStringAsFixed(2)}",
                        style: AppTheme.headlineSmall.copyWith(
                          color: isTopUp ? AppTheme.success : AppTheme.error,
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: (index * 50).ms).slideX(begin: 0.1);
            },
          );
        },
      ),
    );
  }
}
