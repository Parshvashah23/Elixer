import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import 'my_vehicles_screen.dart';
import 'settings_screen.dart';
import 'notifications_screen.dart';
import 'support_faq_screen.dart';
import 'transaction_history_screen.dart';
import 'saved_locations_screen.dart';
import 'personal_info_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text("Profile", style: AppTheme.headlineLarge),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // User Info
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {}, // Add edit profile logic if needed
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 50,
                        backgroundColor: AppTheme.bgSurface,
                        child: Icon(Iconsax.user, size: 50, color: AppTheme.primary),
                      ),
                      const SizedBox(height: 16),
                      Text(user?.displayName ?? "Guest User", style: AppTheme.headlineLarge),
                      Text(user?.email ?? "no-email@elixer.com", style: AppTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Profile Options
            _ProfileTile(
              icon: Iconsax.user_edit, 
              label: "Personal Information",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PersonalInfoScreen())),
            ),
            _ProfileTile(
              icon: Iconsax.setting, 
              label: "App Settings",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen())),
            ),
            _ProfileTile(
              icon: Iconsax.wallet_2, 
              label: "Transaction History",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const TransactionHistoryScreen())),
            ),
            _ProfileTile(
              icon: Iconsax.car, 
              label: "My Vehicles",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MyVehiclesScreen())),
            ),
            _ProfileTile(
              icon: Iconsax.location, 
              label: "Saved Locations",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SavedLocationsScreen())),
            ),
            _ProfileTile(
              icon: Iconsax.notification, 
              label: "Notifications",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationsScreen())),
            ),
            _ProfileTile(
              icon: Iconsax.info_circle, 
              label: "Support & FAQ",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SupportFAQScreen())),
            ),
            const SizedBox(height: 20),
            
            // Logout
            _ProfileTile(
              icon: Iconsax.logout, 
              label: "Logout", 
              color: AppTheme.error,
              onTap: () async {
                await FirebaseAuth.instance.signOut();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback? onTap;

  const _ProfileTile({required this.icon, required this.label, this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        onTap: onTap,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Icon(icon, color: color ?? AppTheme.primary, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label, 
                style: AppTheme.labelLarge.copyWith(color: color ?? AppTheme.textPrimary),
              ),
            ),
            const Icon(Icons.chevron_right, color: AppTheme.textMuted, size: 20),
          ],
        ),
      ),
    );
  }
}
