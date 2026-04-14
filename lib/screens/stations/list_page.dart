import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../models/station_model.dart';

import '../../services/firestore_service.dart';
import 'station_detail_screen.dart';

import 'package:geolocator/geolocator.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  String _filter = 'all'; // 'all', 'available', 'fast', 'nearest'
  Position? _currentPos;

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  void _determinePosition() async {
    try {
      Position position = await Geolocator.getCurrentPosition();
      setState(() => _currentPos = position);
    } catch (_) {}
  }
  
  @override
  Widget build(BuildContext context) {
    final firestore = FirestoreService();

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text("Nearby Stations", style: AppTheme.headlineLarge),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Iconsax.filter, color: AppTheme.primary),
            onSelected: (value) => setState(() => _filter = value),
            color: Theme.of(context).cardColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            itemBuilder: (context) => [
              PopupMenuItem(value: 'all', child: Text("Show All", style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color))),
              PopupMenuItem(value: 'nearest', child: Text("Nearest", style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color))),
              PopupMenuItem(value: 'available', child: Text("Available Only", style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color))),
              PopupMenuItem(value: 'fast', child: Text("Fast DC Only", style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color))),
            ],
          ),
        ],
      ),
      body: StreamBuilder<List<StationModel>>(
        stream: firestore.stationsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: AppTheme.primary));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No stations found", style: AppTheme.bodyMedium));
          }

          // Combine static hubs with Firestore data
          var firestoreStations = snapshot.data!;
          final mergedMap = {for (var s in StationModel.allStations) s.id: s};
          for (var s in firestoreStations) {
            mergedMap[s.id] = s;
          }
          var stations = mergedMap.values.toList();
          List<StationModel> filtered = [];
          
          // Apply Logic Filter & Sort
          if (_filter == 'all') {
            filtered = stations;
          } else if (_filter == 'available') {
            filtered = stations.where((s) => s.isAvailable).toList();
          } else if (_filter == 'fast') {
            filtered = stations.where((s) => s.hasFastCharging).toList();
          } else if (_filter == 'nearest' && _currentPos != null) {
            filtered = List.from(stations);
            filtered.sort((a, b) {
              final distA = Geolocator.distanceBetween(_currentPos!.latitude, _currentPos!.longitude, a.lat, a.lng);
              final distB = Geolocator.distanceBetween(_currentPos!.latitude, _currentPos!.longitude, b.lat, b.lng);
              return distA.compareTo(distB);
            });
          } else {
            filtered = stations;
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final station = filtered[index];
              final isAvailable = station.status == 'available';
              
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: GlassCard(
                  onTap: () => Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => StationDetailScreen(station: station))
                  ),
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
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: station.imageUrl != null && station.imageUrl!.startsWith('http')
                            ? Image.network(station.imageUrl!, fit: BoxFit.cover)
                            : const Icon(Iconsax.flash_1, color: AppTheme.primary, size: 30),
                        ),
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
                                  station.status.toUpperCase(),
                                  style: AppTheme.labelSmall.copyWith(
                                    color: isAvailable ? AppTheme.success : (station.status == 'busy' ? AppTheme.warning : AppTheme.error),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(station.rating.toString(), style: AppTheme.labelSmall),
                                    const SizedBox(width: 4),
                                    const Icon(Iconsax.star5, color: AppTheme.warning, size: 14),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              station.name,
                              style: AppTheme.headlineMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "${station.connectors.join(', ')} • ₹${station.pricePerUnit}/kWh",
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
          );
        }
      ),
    );
  }
}
