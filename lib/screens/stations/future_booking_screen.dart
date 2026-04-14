import 'package:flutter/material.dart';
import '../../models/station_model.dart';
import '../../models/booking_model.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/neon_button.dart';
import '../../services/firestore_service.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FutureBookingScreen extends StatefulWidget {
  final StationModel station;

  const FutureBookingScreen({super.key, required this.station});

  @override
  State<FutureBookingScreen> createState() => _FutureBookingScreenState();
}

class _FutureBookingScreenState extends State<FutureBookingScreen> {
  DateTime _selectedDate = DateTime.now();
  String? _selectedSlot;
  bool _payNow = true;
  final FirestoreService _firestoreService = FirestoreService();

  final List<String> _slots = [
    "09:00 AM", "09:30 AM", "10:00 AM", "10:30 AM",
    "11:00 AM", "11:30 AM", "12:00 PM", "12:30 PM",
    "01:00 PM", "01:30 PM", "02:00 PM", "02:30 PM",
    "03:00 PM", "03:30 PM", "04:00 PM", "04:30 PM",
    "05:00 PM", "05:30 PM", "06:00 PM", "06:30 PM",
  ];

  void _handleBooking() async {
    if (_selectedSlot == null) return;

    final booking = BookingModel(
      id: '', // Will be assigned by Firestore
      userId: FirebaseAuth.instance.currentUser?.uid ?? 'guest',
      stationId: widget.station.id,
      stationName: widget.station.name,
      date: _selectedDate,
      timeSlot: _selectedSlot!,
      status: _payNow ? 'paid' : 'reserved',
      amount: 50.0, // Fixed reservation fee for demo
    );

    try {
      await _firestoreService.createBooking(booking, payNow: _payNow);
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: AppTheme.bgSurface,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            title: const Icon(Iconsax.tick_circle, color: AppTheme.success, size: 64),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Booking Confirmed!", style: AppTheme.headlineLarge),
                const SizedBox(height: 8),
                Text("Your slot at ${widget.station.name} is reserved for ${DateFormat('dd MMM').format(_selectedDate)} at $_selectedSlot.",
                  textAlign: TextAlign.center,
                  style: AppTheme.bodyMedium,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  Navigator.pop(context); // Back to details
                  Navigator.pop(context); // Back to map/list
                },
                child: const Text("Awesome!", style: TextStyle(color: AppTheme.primary)),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Text("Schedule Session", style: AppTheme.headlineMedium),
      ),
      body: Column(
        children: [
          // Date Selector
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 7,
              itemBuilder: (context, index) {
                final date = DateTime.now().add(Duration(days: index));
                final isSelected = DateFormat('yyyMMdd').format(date) == DateFormat('yyyMMdd').format(_selectedDate);

                return GestureDetector(
                  onTap: () => setState(() => _selectedDate = date),
                  child: Container(
                    width: 70,
                    margin: const EdgeInsets.only(right: 12),
                    child: GlassCard(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      color: isSelected ? AppTheme.primaryGlow : null,
                      borderColor: isSelected ? AppTheme.primary : null,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(DateFormat('EEE').format(date), style: AppTheme.labelSmall),
                          const SizedBox(height: 4),
                          Text(DateFormat('dd').format(date), style: AppTheme.headlineMedium),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text("Available Slots", style: AppTheme.headlineLarge),
            ),
          ),
          const SizedBox(height: 16),

          // Slots Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 2.2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: _slots.length,
              itemBuilder: (context, index) {
                final slot = _slots[index];
                final isSelected = _selectedSlot == slot;

                return GestureDetector(
                  onTap: () => setState(() => _selectedSlot = slot),
                  child: GlassCard(
                    padding: EdgeInsets.zero,
                    color: isSelected ? AppTheme.primary.withOpacity(0.2) : null,
                    borderColor: isSelected ? AppTheme.primary : null,
                    child: Center(
                      child: Text(slot, 
                        style: AppTheme.labelLarge.copyWith(
                          color: isSelected ? AppTheme.primary : AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Bottom Selection
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.bgSurface,
              border: const Border(top: BorderSide(color: AppTheme.glassBorder)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Booking Charge", style: AppTheme.labelSmall),
                        Text("₹50.00", style: AppTheme.headlineMedium.copyWith(color: AppTheme.primary)),
                      ],
                    ),
                    Row(
                      children: [
                        const Text("Pay Now", style: TextStyle(color: AppTheme.textSecondary)),
                        Switch(
                          value: _payNow,
                          onChanged: (v) => setState(() => _payNow = v),
                          activeColor: AppTheme.primary,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                NeonButton(
                  label: _payNow ? "Pay & Confirm" : "Reserve Slot",
                  onPressed: _selectedSlot != null ? _handleBooking : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
