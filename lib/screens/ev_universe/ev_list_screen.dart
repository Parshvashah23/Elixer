import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/neon_button.dart';
import '../../models/ev_model.dart';
import '../../services/firestore_service.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter_animate/flutter_animate.dart';

class EvListScreen extends StatefulWidget {
  final int? requiredPassengers;
  const EvListScreen({super.key, this.requiredPassengers});

  @override
  State<EvListScreen> createState() => _EvListScreenState();
}

class _EvListScreenState extends State<EvListScreen> {
  String _selectedSegment = 'All';
  final List<String> _segments = ['All', 'hatchback', 'sedan', 'suv', 'luxury'];

  @override
  Widget build(BuildContext context) {
    var filteredList = evCatalog;
    
    // Filter by passengers
    if (widget.requiredPassengers != null) {
      filteredList = filteredList.where((car) => car.passengerCapacity >= widget.requiredPassengers!).toList();
    }

    // Filter by segment
    if (_selectedSegment != 'All') {
      filteredList = filteredList.where((car) => car.segment == _selectedSegment).toList();
    }

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Text(
          widget.requiredPassengers != null ? "Best for ${widget.requiredPassengers} People" : "EV Universe", 
          style: AppTheme.headlineMedium
        ),
      ),
      body: Column(
        children: [
          // Segment Filter
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _segments.length,
              itemBuilder: (context, index) {
                final segment = _segments[index];
                final isSelected = _selectedSegment == segment;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedSegment = segment),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.primary : AppTheme.bgSurface,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: isSelected ? AppTheme.primary : AppTheme.glassBorder),
                      ),
                      child: Text(
                        segment[0].toUpperCase() + segment.substring(1),
                        style: AppTheme.labelSmall.copyWith(color: isSelected ? Colors.black : Colors.white),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: filteredList.isEmpty 
              ? Center(child: Text("No EVs match your search", style: AppTheme.bodyMedium))
              : GridView.builder(
                padding: const EdgeInsets.all(20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.62,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: filteredList.length,
                itemBuilder: (context, index) {
                  final car = filteredList[index];
                  return _EvCard(car: car);
                },
              ),
          ),
        ],
      ),
    );
  }
}

class _EvCard extends StatelessWidget {
  final EVModel car;
  const _EvCard({required this.car});

  void _showRentalOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.bgSurface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) => _RentalSheet(car: car),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: AppTheme.bgElevated,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.network(car.imageUrl, fit: BoxFit.cover, errorBuilder: (c, e, s) => const Icon(Icons.directions_car, size: 40)),
            ),
          ),
          const SizedBox(height: 12),
          Text(car.brand, style: AppTheme.labelSmall.copyWith(color: AppTheme.primary)),
          Text("${car.model} ${car.variant}", style: AppTheme.labelLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Iconsax.user, size: 12, color: AppTheme.textMuted),
              const SizedBox(width: 4),
              Text("${car.passengerCapacity} Seats", style: AppTheme.labelSmall.copyWith(color: AppTheme.textMuted)),
              const Spacer(),
              Text("Range: ${car.rangeKm}km", style: AppTheme.labelSmall),
            ],
          ),
          const SizedBox(height: 12),
          NeonButton(
            label: "Rent Now",
            onPressed: () => _showRentalOptions(context),
          ),
        ],
      ),
    );
  }
}

class _RentalSheet extends StatefulWidget {
  final EVModel car;
  const _RentalSheet({required this.car});

  @override
  State<_RentalSheet> createState() => _RentalSheetState();
}

class _RentalSheetState extends State<_RentalSheet> {
  String _pricingType = 'hr'; // 'hr' or 'km'
  final FirestoreService _firestoreService = FirestoreService();

  void _confirmRental() async {
    final vehicle = {
      'brand': widget.car.brand,
      'model': widget.car.model,
      'variant': widget.car.variant,
      'imageUrl': widget.car.imageUrl,
      'isRental': true,
      'pricingType': _pricingType,
      'rate': _pricingType == 'hr' ? widget.car.rentalPriceHr : widget.car.rentalPriceKm,
    };

    try {
      await _firestoreService.addVehicle(vehicle);
      if (mounted) {
        Navigator.pop(context); // Close sheet
        Navigator.pop(context, true); // Close catalog AND return success
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: AppTheme.success,
            content: Text("${widget.car.model} added to your vehicles!", style: const TextStyle(color: Colors.white)),
          ),
        );
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: AppTheme.glassBorder, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 24),
          Text("Rental Options", style: AppTheme.headlineLarge),
          const SizedBox(height: 8),
          Text("${widget.car.brand} ${widget.car.model}", style: AppTheme.bodyMedium),
          const SizedBox(height: 32),
          
          Row(
            children: [
              _PricingTile(
                isSelected: _pricingType == 'hr',
                label: "Per Hour",
                price: "₹${widget.car.rentalPriceHr}",
                onTap: () => setState(() => _pricingType = 'hr'),
              ),
              const SizedBox(width: 16),
              _PricingTile(
                isSelected: _pricingType == 'km',
                label: "Per Kilometer",
                price: "₹${widget.car.rentalPriceKm}",
                onTap: () => setState(() => _pricingType = 'km'),
              ),
            ],
          ),
          
          const SizedBox(height: 40),
          NeonButton(
            label: "Confirm Rental",
            onPressed: _confirmRental,
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _PricingTile extends StatelessWidget {
  final bool isSelected;
  final String label;
  final String price;
  final VoidCallback onTap;

  const _PricingTile({required this.isSelected, required this.label, required this.price, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: GlassCard(
          padding: const EdgeInsets.all(16),
          color: isSelected ? AppTheme.primaryGlow : null,
          borderColor: isSelected ? AppTheme.primary : null,
          child: Column(
            children: [
              Text(label, style: AppTheme.labelSmall),
              const SizedBox(height: 4),
              Text(price, style: AppTheme.headlineMedium.copyWith(color: isSelected ? AppTheme.primary : Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}
