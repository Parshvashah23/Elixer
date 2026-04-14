import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text("Nearby Stations", style: AppTheme.headlineLarge),
        actions: [
          IconButton(
            icon: const Icon(Iconsax.filter, color: AppTheme.primary),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 8,
        itemBuilder: (context, index) {
          final isAvailable = index % 3 != 0;
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: GlassCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Station Image Placeholder
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppTheme.bgElevated,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.glassBorder),
                    ),
                    child: const Icon(Iconsax.flash_1, color: AppTheme.primary, size: 30),
                  ),
                  const SizedBox(width: 16),
                  // Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              isAvailable ? "Available" : "Busy",
                              style: AppTheme.labelSmall.copyWith(
                                color: isAvailable ? AppTheme.success : AppTheme.warning,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Icon(Iconsax.star5, color: AppTheme.warning, size: 14),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Elixer Hub — ${['Hauz Khas', 'Saket', 'Cyber City'][index % 3]}",
                          style: AppTheme.headlineMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "0.8 km • CCS2, Type 2",
                          style: AppTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(delay: (index * 100).ms).slideY(begin: 0.1);
        },
      ),
    );
  }
}
