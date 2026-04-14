import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/neon_button.dart';
import '../../services/firestore_service.dart';

class MyVehiclesScreen extends StatelessWidget {
  const MyVehiclesScreen({super.key});

  void _showAddVehicleDialog(BuildContext context) {
    final nameController = TextEditingController();
    final regController = TextEditingController();
    final firestore = FirestoreService();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.bgSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text("Add Vehicle", style: AppTheme.headlineLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Vehicle Model (e.g. Tesla Model 3)"),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: regController,
              decoration: const InputDecoration(labelText: "Registration No."),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          NeonButton(
            label: "Add Vehicle",
            width: 120,
            onPressed: () async {
              if (nameController.text.isNotEmpty) {
                await firestore.addVehicle({
                  'brand': nameController.text.split(' ').first,
                  'model': nameController.text,
                  'regNo': regController.text,
                  'isRental': false,
                });
                if (context.mounted) Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final firestore = FirestoreService();

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Text("My Vehicles", style: AppTheme.headlineLarge),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            StreamBuilder<List<Map<String, dynamic>>>(
              stream: firestore.vehiclesStream(),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Column(
                        children: [
                          Icon(Iconsax.car, color: AppTheme.textMuted.withOpacity(0.3), size: 48),
                          const SizedBox(height: 12),
                          Text("No vehicles added yet", style: AppTheme.labelSmall),
                        ],
                      ),
                    ),
                  );
                }

                final vehicles = snapshot.data!;
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: vehicles.length,
                  itemBuilder: (context, index) {
                    final vehicle = vehicles[index];
                    final isRental = vehicle['isRental'] ?? false;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: GlassCard(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryGlow,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Icon(Iconsax.car, color: AppTheme.primary, size: 30),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(vehicle['model'] ?? 'Unknown EV', style: AppTheme.headlineMedium),
                                      Text(vehicle['regNo'] ?? 'No plate', style: AppTheme.labelSmall.copyWith(color: AppTheme.textMuted)),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: (isRental ? AppTheme.info : AppTheme.success).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: isRental ? AppTheme.info : AppTheme.success),
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        isRental ? "Rental" : "Owned", 
                                        style: AppTheme.labelSmall.copyWith(color: isRental ? AppTheme.info : AppTheme.success)
                                      ),
                                      const SizedBox(width: 8),
                                      IconButton(
                                        icon: const Icon(Iconsax.trash, size: 18, color: AppTheme.error),
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                        onPressed: () async {
                                          final confirm = await showDialog<bool>(
                                            context: context,
                                            builder: (context) => AlertDialog(
                                              title: const Text("Delete Vehicle"),
                                              content: const Text("Are you sure you want to remove this vehicle?"),
                                              actions: [
                                                TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("No")),
                                                TextButton(onPressed: () => Navigator.pop(context, true), child: const Text("Yes", style: TextStyle(color: AppTheme.error))),
                                              ],
                                            ),
                                          );
                                          if (confirm == true) {
                                            await firestore.deleteVehicle(vehicle['id']);
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _StatItem(label: "Battery", value: "85%", icon: Iconsax.grammerly),
                                _StatItem(label: "Range", value: "320 km", icon: Iconsax.routing),
                                _StatItem(label: "Status", value: "Good", icon: Iconsax.status),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }
            ),
            const SizedBox(height: 32),
            NeonButton(
              label: "Add New Vehicle",
              onPressed: () => _showAddVehicleDialog(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatItem({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.primary, size: 20),
        const SizedBox(height: 8),
        Text(value, style: AppTheme.headlineSmall),
        Text(label, style: AppTheme.labelSmall.copyWith(color: AppTheme.textMuted)),
      ],
    );
  }
}
