import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../services/firestore_service.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestore = FirestoreService();

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Text("Notifications", style: AppTheme.headlineLarge),
      ),
      body: StreamBuilder<Map<String, dynamic>>(
        stream: firestore.settingsStream(),
        builder: (context, snapshot) {
          final settings = snapshot.data ?? {};
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              _NotificationToggle(
                title: "Charging Updates",
                subtitle: "Get notified when your vehicle starts or stops charging.",
                value: settings['notif_charging'] ?? true,
                onChanged: (v) => firestore.updateSetting('notif_charging', v),
              ),
              _NotificationToggle(
                title: "Nearby Stations",
                subtitle: "Alerts for when you're low on battery and near a station.",
                value: settings['notif_nearby'] ?? true,
                onChanged: (v) => firestore.updateSetting('notif_nearby', v),
              ),
              _NotificationToggle(
                title: "Promotions & Offers",
                subtitle: "Receive updates on special discounts and partner deals.",
                value: settings['notif_promo'] ?? false,
                onChanged: (v) => firestore.updateSetting('notif_promo', v),
              ),
              _NotificationToggle(
                title: "Security Alerts",
                subtitle: "Critical updates related to your account security.",
                value: settings['notif_security'] ?? true,
                onChanged: (v) => firestore.updateSetting('notif_security', v),
              ),
              _NotificationToggle(
                title: "App Updates",
                subtitle: "Feature announcements and system improvements.",
                value: settings['notif_updates'] ?? true,
                onChanged: (v) => firestore.updateSetting('notif_updates', v),
              ),
            ],
          );
        }
      ),
    );
  }
}

class _NotificationToggle extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final Function(bool) onChanged;

  const _NotificationToggle({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GlassCard(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTheme.headlineSmall),
                  const SizedBox(height: 4),
                  Text(
                    subtitle, 
                    style: AppTheme.bodySmall.copyWith(color: AppTheme.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: AppTheme.primary,
              activeTrackColor: AppTheme.primaryGlow,
            ),
          ],
        ),
      ),
    );
  }
}
