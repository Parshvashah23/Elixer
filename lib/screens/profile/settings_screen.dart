import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../services/firestore_service.dart';
import '../../services/firestore_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestore = FirestoreService();

    return Scaffold(
      appBar: AppBar(
        title: Text("App Settings", style: AppTheme.headlineLarge),
      ),
      body: StreamBuilder<Map<String, dynamic>>(
        stream: firestore.settingsStream(),
        builder: (context, snapshot) {
          final settings = snapshot.data ?? {};
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const _SectionHeader(title: "Preferences"),
              _SettingsTile(icon: Iconsax.global, title: "Language", trailing: settings['language'] ?? "English (US)"),
              _SettingsTile(icon: Iconsax.ruler, title: "Units", trailing: settings['units'] ?? "Kilometers (km)"),
              _SettingsTile(
                icon: Iconsax.notification, 
                title: "App Notifications", 
                isSwitch: true, 
                value: settings['notifications'] ?? true,
                onChanged: (v) => firestore.updateSetting('notifications', v),
              ),
              const SizedBox(height: 32),
              
              const _SectionHeader(title: "Security"),
              _SettingsTile(
                icon: Iconsax.finger_scan, 
                title: "Biometric Login", 
                isSwitch: true, 
                value: settings['biometric'] ?? true,
                onChanged: (v) => firestore.updateSetting('biometric', v),
              ),
              _SettingsTile(
                icon: Iconsax.lock, 
                title: "Two-Factor Auth", 
                isSwitch: true, 
                value: settings['2fa'] ?? false,
                onChanged: (v) => firestore.updateSetting('2fa', v),
              ),
              const SizedBox(height: 32),
              
              const _SectionHeader(title: "Data"),
              _SettingsTile(icon: Iconsax.cloud_plus, title: "Sync Data", trailing: "Daily"),
              _SettingsTile(icon: Iconsax.trash, title: "Clear Cache", color: AppTheme.error),
            ],
          );
        }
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

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? trailing;
  final bool isSwitch;
  final bool value;
  final Color? color;
  final Function(bool)? onChanged;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.trailing,
    this.isSwitch = false,
    this.value = false,
    this.color,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Icon(icon, color: color ?? AppTheme.primary, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(title, style: AppTheme.labelLarge.copyWith(color: color ?? AppTheme.textPrimary)),
            ),
            if (isSwitch)
              Switch(
                value: value,
                onChanged: onChanged,
                activeColor: AppTheme.primary,
                activeTrackColor: AppTheme.primaryGlow,
              )
            else if (trailing != null)
              Text(trailing!, style: AppTheme.labelSmall.copyWith(color: AppTheme.textMuted))
            else
              const Icon(Icons.chevron_right, color: AppTheme.textMuted, size: 20),
          ],
        ),
      ),
    );
  }
}
