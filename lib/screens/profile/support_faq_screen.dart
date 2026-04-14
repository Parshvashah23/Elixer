import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/neon_button.dart';

class SupportFAQScreen extends StatelessWidget {
  const SupportFAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Text("Support & FAQ", style: AppTheme.headlineLarge),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _SectionHeader(title: "Common Questions"),
          _FAQTile(
            question: "How do I start a charging session?",
            answer: "Simply scan the QR code located on the Elixer station or enter the station ID manually in the 'Scan' tab.",
          ),
          _FAQTile(
            question: "What are the charging rates?",
            answer: "Rates vary by station and connector type. You can see the specific rate (per kWh) on the station details page before starting.",
          ),
          _FAQTile(
            question: "Is my payment information secure?",
            answer: "Yes, Elixer uses bank-grade encryption and secure gateways to process all your transactions.",
          ),
          _FAQTile(
            question: "How do I request a refund?",
            answer: "If you encounter any issues with a session, please reach out to our support team within 24 hours through the 'Report Issue' button below.",
          ),
          const SizedBox(height: 48),
          
          _SectionHeader(title: "Contact Us"),
          GlassCard(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(Iconsax.message_question, color: AppTheme.primary, size: 24),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("24/7 Priority Support", style: AppTheme.headlineSmall),
                        Text("Average response time: 5 mins", style: AppTheme.bodySmall.copyWith(color: AppTheme.textSecondary)),
                      ],
                    ),
                  ],
                ),
                NeonButton(
                  label: "Chat with Support",
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, left: 4),
      child: Text(
        title.toUpperCase(),
        style: AppTheme.labelSmall.copyWith(color: AppTheme.textMuted, letterSpacing: 1.5, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _FAQTile extends StatefulWidget {
  final String question;
  final String answer;

  const _FAQTile({required this.question, required this.answer});

  @override
  State<_FAQTile> createState() => _FAQTileState();
}

class _FAQTileState extends State<_FAQTile> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        onTap: () => setState(() => _isExpanded = !_isExpanded),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(widget.question, style: AppTheme.labelLarge),
                ),
                Icon(
                  _isExpanded ? Iconsax.arrow_up_2 : Iconsax.arrow_down_1, 
                  color: AppTheme.textMuted, 
                  size: 18
                ),
              ],
            ),
            if (_isExpanded) ...[
              const SizedBox(height: 12),
              Divider(color: AppTheme.glassBorder),
              const SizedBox(height: 12),
              Text(
                widget.answer, 
                style: AppTheme.bodySmall.copyWith(color: AppTheme.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
