import 'package:flutter/material.dart';
import '../../models/station_model.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/neon_button.dart';
import 'package:iconsax/iconsax.dart';
import 'future_booking_screen.dart';
import '../scanner/qr_scanner_screen.dart';

class StationDetailScreen extends StatelessWidget {
  final StationModel station;

  const StationDetailScreen({super.key, required this.station});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: CustomScrollView(
        slivers: [
          // Header with Image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    station.imageUrl ?? 'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?w=800',
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppTheme.bgDark.withOpacity(0.8), Colors.transparent],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(station.name, style: AppTheme.displaySmall),
                            const SizedBox(height: 4),
                            Text(station.address, style: AppTheme.bodyMedium),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: station.isAvailable ? AppTheme.success.withOpacity(0.1) : AppTheme.error.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: station.isAvailable ? AppTheme.success : AppTheme.error),
                        ),
                        child: Text(
                          station.status.toUpperCase(),
                          style: AppTheme.labelSmall.copyWith(color: station.isAvailable ? AppTheme.success : AppTheme.error),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Info Grid
                  Row(
                    children: [
                      _InfoTile(icon: Iconsax.flash_1, label: "Power", value: station.hasFastCharging ? "Fast DC 60kW" : "AC 22kW"),
                      const SizedBox(width: 16),
                      _InfoTile(icon: Iconsax.money_2, label: "Price", value: "₹${station.pricePerUnit}/kWh"),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _InfoTile(icon: Iconsax.clock, label: "Slots", value: "${station.availableSlots}/${station.totalSlots} Avail"),
                      const SizedBox(width: 16),
                      _InfoTile(icon: Iconsax.star5, label: "Rating", value: "${station.rating} Stars"),
                    ],
                  ),

                  const SizedBox(height: 32),
                  Text("Connectors", style: AppTheme.headlineMedium),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    children: station.connectors.map((c) => Chip(
                      label: Text(c, style: AppTheme.labelSmall.copyWith(color: AppTheme.primary)),
                      backgroundColor: AppTheme.primaryGlow,
                    )).toList(),
                  ),

                  const SizedBox(height: 32),
                  Text("Supported Vehicles", style: AppTheme.headlineMedium),
                  const SizedBox(height: 12),
                  Text(station.supportedVehicles.join(", "), style: AppTheme.bodyMedium),

                  const SizedBox(height: 100), // Space for bottom buttons
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppTheme.bgSurface.withOpacity(0.9),
          border: const Border(top: BorderSide(color: AppTheme.glassBorder)),
        ),
        child: Row(
          children: [
            Expanded(
              child: NeonButton(
                label: "Scan to Charge",
                icon: Iconsax.scan,
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const QrScannerScreen())),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: NeonButton(
                label: "Schedule Slot",
                isOutlined: true,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FutureBookingScreen(station: station)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppTheme.primary, size: 20),
            const SizedBox(height: 8),
            Text(label, style: AppTheme.labelSmall),
            const SizedBox(height: 4),
            Text(value, style: AppTheme.headlineSmall, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}
