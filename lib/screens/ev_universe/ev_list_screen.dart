import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';

class EvListScreen extends StatelessWidget {
  const EvListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text("EV Universe", style: AppTheme.headlineLarge),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: 6,
        itemBuilder: (context, index) {
          final cars = ["Tesla Model 3", "Audi e-tron", "Tata Nexon EV", "Hyundai IONIQ 5", "Kia EV6", "MG ZS EV"];
          return GlassCard(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Car Image Placeholder
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.bgElevated,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Icon(Icons.directions_car, color: AppTheme.primary, size: 40),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(cars[index % cars.length], style: AppTheme.labelLarge),
                const SizedBox(height: 4),
                Text("Range: 450 km", style: AppTheme.labelSmall),
                const SizedBox(height: 8),
                Text("₹${[25, 45, 15, 60][index % 4]} Lakhs", style: AppTheme.labelLarge.copyWith(color: AppTheme.primary)),
              ],
            ),
          );
        },
      ),
    );
  }
}
