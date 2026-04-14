import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/neon_button.dart';
import '../../services/firestore_service.dart';

class SavedLocationsScreen extends StatelessWidget {
  const SavedLocationsScreen({super.key});

  void _showAddLocationDialog(BuildContext context) {
    final nameController = TextEditingController();
    final addressController = TextEditingController();
    final firestore = FirestoreService();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text("Save Location", style: AppTheme.headlineLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name (e.g. Home, Office)"),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: addressController,
              decoration: const InputDecoration(labelText: "Address"),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          NeonButton(
            label: "Save",
            width: 100,
            onPressed: () async {
              if (nameController.text.isNotEmpty && addressController.text.isNotEmpty) {
                // For demo, using dummy coordinates. In a real app, use Geocoding.
                await firestore.addSavedLocation(
                  nameController.text, 
                  addressController.text, 
                  19.1136, 
                  72.8697
                );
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
      appBar: AppBar(
        title: Text("Saved Locations", style: AppTheme.headlineLarge),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            StreamBuilder<List<Map<String, dynamic>>>(
              stream: firestore.savedLocationsStream(),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 60),
                      child: Column(
                        children: [
                          Icon(Iconsax.location, color: Theme.of(context).hintColor.withOpacity(0.3), size: 48),
                          const SizedBox(height: 16),
                          Text("No saved locations yet", style: AppTheme.bodyMedium),
                        ],
                      ),
                    ),
                  );
                }

                final locations = snapshot.data!;
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: locations.length,
                  itemBuilder: (context, index) {
                    final loc = locations[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: GlassCard(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryGlow,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Iconsax.location, color: AppTheme.primary),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(loc['name'] ?? 'Location', style: AppTheme.headlineMedium),
                                  Text(loc['address'] ?? '', style: AppTheme.bodySmall, overflow: TextOverflow.ellipsis),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Iconsax.trash, color: AppTheme.error, size: 20),
                              onPressed: () => firestore.deleteSavedLocation(loc['id']),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 32),
            NeonButton(
              label: "Add New Location",
              onPressed: () => _showAddLocationDialog(context),
            ),
          ],
        ),
      ),
    );
  }
}
