import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/neon_button.dart';
import '../../models/station_model.dart';
import '../../services/firestore_service.dart';
import '../../utils/locations.dart';
import '../stations/station_detail_screen.dart';
import '../ev_universe/ev_list_screen.dart';
import 'package:iconsax/iconsax.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:math' show cos, sqrt, asin;
import 'dart:async'; // Added for StreamSubscription

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController _mapController;
  final TextEditingController _sourceController = TextEditingController();
  final TextEditingController _destController = TextEditingController();
  final FirestoreService _firestoreService = FirestoreService();
  StreamSubscription? _stationsSubscription;
  
  List<StationModel> _allStations = [];
  List<StationModel> _filteredStations = [];
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};
  bool _isJourneyStarted = false;
  LatLng? _currentLocation;
  PopularLocation? _sourceLocation;
  PopularLocation? _targetDestination;
  
  bool _showSourceSuggestions = false;
  bool _showDestSuggestions = false;
  List<PopularLocation> _sourceSuggestions = [];
  List<PopularLocation> _destSuggestions = [];

  bool _showPlanOverlay = false;

  // Default camera position (Mumbai)
  static const CameraPosition _kInitialPosition = CameraPosition(
    target: LatLng(19.1136, 72.8697),
    zoom: 11.5,
  );

  @override
  void initState() {
    super.initState();
    // Initialize with static hubs immediately
    _allStations = StationModel.allStations;
    _filteredStations = List.from(_allStations);
    _updateMarkers();
    
    // Listen to Firestore updates properly (Subscription model)
    _stationsSubscription = _firestoreService.stationsStream().listen((firestoreStations) {
      if (mounted) {
        setState(() {
          final mergedMap = {for (var s in StationModel.allStations) s.id: s};
          for (var s in firestoreStations) {
            mergedMap[s.id] = s;
          }
          _allStations = mergedMap.values.toList();
          if (!_isJourneyStarted) {
            _filteredStations = _allStations;
          }
          _updateMarkers();
        });
      }
    });

    _fetchCurrentLocation();
  }

  @override
  void dispose() {
    _stationsSubscription?.cancel();
    _sourceController.dispose();
    _destController.dispose();
    super.dispose();
  }

  Future<void> _fetchCurrentLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
        Position position = await Geolocator.getCurrentPosition();
        setState(() {
          _currentLocation = LatLng(position.latitude, position.longitude);
        });
        // Removed auto-zoom to keep Mumbai overview
      } else {
        setState(() {
          _currentLocation = const LatLng(19.1136, 72.8697);
        });
      }
    } catch (e) {
      debugPrint("Error fetching location: $e");
    }
  }

  List<StationModel> _lastKnownStations = [];

  void _updateMarkers() {
    // Only update if stations or journey state actually changed
    if (_allStations == _lastKnownStations && _markers.isNotEmpty && !_isJourneyStarted) return;
    
    _lastKnownStations = List.from(_allStations);

    setState(() {
      _markers = _allStations.map((station) {
        bool isNearRoute = false;
        if (_isJourneyStarted && _sourceLocation != null && _targetDestination != null) {
          double distToStart = _coordinateDistance(station.lat, station.lng, _sourceLocation!.position.latitude, _sourceLocation!.position.longitude);
          double distToEnd = _coordinateDistance(station.lat, station.lng, _targetDestination!.position.latitude, _targetDestination!.position.longitude);
          if (distToStart < 30 || distToEnd < 30) isNearRoute = true;
        }

        return Marker(
          markerId: MarkerId(station.id),
          position: LatLng(station.lat, station.lng),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => StationDetailScreen(station: station)),
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            _isJourneyStarted && isNearRoute 
              ? BitmapDescriptor.hueYellow 
              : (station.isAvailable ? BitmapDescriptor.hueAzure : BitmapDescriptor.hueRed),
          ),
        );
      }).toSet();

      // Add Source & Destination Markers if journey started
      if (_isJourneyStarted) {
        if (_sourceLocation != null) {
          _markers.add(Marker(
            markerId: const MarkerId("source_pin"),
            position: _sourceLocation!.position,
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueCyan),
          ));
        }
        if (_targetDestination != null) {
          _markers.add(Marker(
            markerId: const MarkerId("dest_pin"),
            position: _targetDestination!.position,
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
          ));
        }
      }
    });
  }

  void _onSourceChanged(String query) {
    if (query.isEmpty) {
      setState(() {
        _showSourceSuggestions = false;
        _sourceSuggestions = [];
      });
      return;
    }
    setState(() {
      _sourceSuggestions = mumbaiPopularLocations
          .where((l) => l.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
      _showSourceSuggestions = _sourceSuggestions.isNotEmpty;
    });
  }

  void _onDestChanged(String query) {
    if (query.isEmpty) {
      setState(() {
        _showDestSuggestions = false;
        _destSuggestions = [];
      });
      return;
    }
    setState(() {
      _destSuggestions = mumbaiPopularLocations
          .where((l) => l.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
      _showDestSuggestions = _destSuggestions.isNotEmpty;
    });
  }

  void _selectSource(PopularLocation location) {
    setState(() {
      _sourceLocation = location;
      _sourceController.text = location.name;
      _showSourceSuggestions = false;
    });
  }

  void _selectDestination(PopularLocation location) {
    setState(() {
      _targetDestination = location;
      _destController.text = location.name;
      _showDestSuggestions = false;
    });
  }

  double _coordinateDistance(double lat1, double lon1, double lat2, double lon2) {
    var p = 0.017453292519943295;
    var c = cos;
    var a = 0.5 - c((lat2 - lat1) * p) / 2 + c(lat1 * p) * c(lat2 * p) * (1 - c((lon2 - lon1) * p)) / 2;
    return 12742 * asin(sqrt(a));
  }

  void _startJourney(bool ownsCar) async {
    if (_sourceLocation == null || _targetDestination == null) return;
    
    if (!ownsCar) {
      // Ask for passenger count first
      final passengerCount = await _showPassengerCountDialog();
      if (passengerCount == null) return;

      final rented = await Navigator.push<bool>(
        context, 
        MaterialPageRoute(builder: (context) => EvListScreen(requiredPassengers: passengerCount))
      );
      if (rented != true) return;
    }

    setState(() {
      _isJourneyStarted = true;
      _showPlanOverlay = false;
      _polylines = {
        Polyline(
          polylineId: const PolylineId("route"),
          points: [_sourceLocation!.position, _targetDestination!.position],
          color: AppTheme.primary,
          width: 6,
        )
      };

      _filteredStations = _allStations.where((s) {
        double distToStart = _coordinateDistance(s.lat, s.lng, _sourceLocation!.position.latitude, _sourceLocation!.position.longitude);
        double distToEnd = _coordinateDistance(s.lat, s.lng, _targetDestination!.position.latitude, _targetDestination!.position.longitude);
        // Increased radius for better route coverage
        return distToStart < 30 || distToEnd < 30;
      }).toList();
      
      _updateMarkers();

      // Fit map to markers
      LatLngBounds bounds = LatLngBounds(
        southwest: LatLng(
          min(_sourceLocation!.position.latitude, _targetDestination!.position.latitude),
          min(_sourceLocation!.position.longitude, _targetDestination!.position.longitude),
        ),
        northeast: LatLng(
          max(_sourceLocation!.position.latitude, _targetDestination!.position.latitude),
          max(_sourceLocation!.position.longitude, _targetDestination!.position.longitude),
        ),
      );
      _mapController.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
    });
  }

  void _stopJourney() {
    setState(() {
      _isJourneyStarted = false;
      _polylines = {};
      _filteredStations = _allStations;
      _sourceController.clear();
      _destController.clear();
      _sourceLocation = null;
      _targetDestination = null;
      _updateMarkers();
    });
  }

  double min(double a, double b) => a < b ? a : b;
  double max(double a, double b) => a > b ? a : b;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final mapStyle = isDark ? _mapStyleDark : _mapStyleLight;

    return Stack(
      children: [
        // The Map
        GoogleMap(
          initialCameraPosition: _kInitialPosition,
          onMapCreated: (controller) => _mapController = controller,
          myLocationEnabled: true,
          myLocationButtonEnabled: false,
          zoomControlsEnabled: false,
          mapToolbarEnabled: false,
          style: mapStyle,
          markers: _markers,
          polylines: _polylines,
        ),

        // HUD - Search Header
        if (!_isJourneyStarted)
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Plan Trip Shortcut (Left)
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => setState(() => _showPlanOverlay = true),
                    child: GlassCard(
                      color: const Color(0xFF111827).withOpacity(0.8),
                      padding: const EdgeInsets.all(16),
                      child: Icon(Iconsax.routing, color: Theme.of(context).primaryColor, size: 20),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Quick Search Bar
                Expanded(
                  child: GlassCard(
                    color: const Color(0xFF111827).withOpacity(0.8),
                    padding: const EdgeInsets.only(left: 16),
                    child: TextField(
                      controller: _destController,
                      onChanged: _onDestChanged,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Search Destination",
                        hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                        border: InputBorder.none,
                        icon: Icon(Iconsax.search_normal, color: Theme.of(context).primaryColor, size: 20),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () async {
                      final rented = await Navigator.push<bool>(context, MaterialPageRoute(builder: (context) => const EvListScreen()));
                      if (rented == true) {
                        setState(() => _showPlanOverlay = true);
                      }
                    },
                    child: GlassCard(
                      color: const Color(0xFF111827).withOpacity(0.8),
                      padding: const EdgeInsets.all(16),
                      child: Icon(Icons.directions_car, color: Theme.of(context).primaryColor),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Quick Search Suggestions
        if (_showDestSuggestions && !_isJourneyStarted)
        Positioned(
          top: 100,
          left: 16,
          right: 16,
          child: Container(
            constraints: const BoxConstraints(maxHeight: 200),
            child: GlassCard(
              padding: EdgeInsets.zero,
              child: ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: _destSuggestions.length,
                itemBuilder: (context, index) {
                  final loc = _destSuggestions[index];
                  return ListTile(
                    title: Text(loc.name, style: AppTheme.labelLarge),
                    leading: const Icon(Iconsax.location, size: 18),
                    onTap: () {
                      _selectDestination(loc);
                      if (_currentLocation != null) {
                        _selectSource(PopularLocation("Current Location", _currentLocation!));
                        _startJourney(true); // Auto-start journey with quick search
                      }
                    },
                  );
                },
              ),
            ),
          ),
        ),

        // Journey Active HUD
        if (_isJourneyStarted)
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: GlassCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Iconsax.routing, color: AppTheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "${_sourceLocation?.name} → ${_targetDestination?.name}", 
                      style: AppTheme.labelLarge,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: AppTheme.error),
                    onPressed: _stopJourney,
                  ),
                ],
              ),
            ),
          ),
        ),

        // Plan Journey Overlay
        if (_showPlanOverlay)
        Positioned.fill(
          child: Container(
            color: Colors.black54,
            child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: GlassCard(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Plan Your Trip", style: AppTheme.headlineLarge),
                            IconButton(
                              icon: Icon(Icons.close, color: Theme.of(context).primaryColor),
                              onPressed: () => setState(() => _showPlanOverlay = false),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        
                        // Source Input
                        _buildInputField(
                          controller: _sourceController,
                          hint: "Source (Current Location)",
                          icon: Iconsax.location,
                          onChanged: _onSourceChanged,
                          onSuffixTap: () {
                            if (_currentLocation != null) {
                              _selectSource(PopularLocation("Current Location", _currentLocation!));
                            }
                          },
                        ),
                        if (_showSourceSuggestions)
                          _buildSuggestionsList(_sourceSuggestions, _selectSource),

                        const SizedBox(height: 16),
                        
                        // Destination Input
                        _buildInputField(
                          controller: _destController,
                          hint: "Destination",
                          icon: Iconsax.map,
                          onChanged: _onDestChanged,
                        ),
                        if (_showDestSuggestions)
                          _buildSuggestionsList(_destSuggestions, _selectDestination),

                        const SizedBox(height: 32),
                        
                        Text("Vehicle Preference", style: AppTheme.labelLarge),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(child: NeonButton(
                              label: "I Have a Car", 
                              width: double.infinity, 
                              onPressed: () => _startJourney(true),
                            )),
                            const SizedBox(width: 12),
                            Expanded(child: NeonButton(
                              label: "Rent an EV", 
                              isOutlined: true,
                              width: double.infinity, 
                              onPressed: () => _startJourney(false),
                            )),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ).animate().fadeIn(),

        // Bottom horizontal station list (Preview)
        Positioned(
          bottom: 20,
          left: 0,
          right: 0,
            child: SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filteredStations.length,
              itemBuilder: (context, index) {
                final station = _filteredStations[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => StationDetailScreen(station: station))
                  ),
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.82,
                    margin: const EdgeInsets.only(right: 12),
                    child: GlassCard(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: station.isAvailable ? AppTheme.primaryGlow : Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.ev_station, 
                              color: station.isAvailable ? AppTheme.primary : AppTheme.error, 
                              size: 30
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(station.name, style: AppTheme.headlineMedium, overflow: TextOverflow.ellipsis),
                                const SizedBox(height: 4),
                                Text("${station.status.toUpperCase()} • ₹${station.pricePerUnit}/kWh", style: AppTheme.labelSmall),
                                Text(station.address, style: AppTheme.bodySmall.copyWith(color: AppTheme.textMuted), overflow: TextOverflow.ellipsis),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required Function(String) onChanged,
    VoidCallback? onSuffixTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.bgElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.glassBorder),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppTheme.bodyMedium,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: AppTheme.primary, size: 20),
          suffixIcon: onSuffixTap != null 
            ? IconButton(icon: const Icon(Iconsax.gps, size: 18), onPressed: onSuffixTap)
            : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  Widget _buildSuggestionsList(List<PopularLocation> items, Function(PopularLocation) onSelect) {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      constraints: const BoxConstraints(maxHeight: 150),
      decoration: BoxDecoration(
        color: AppTheme.bgSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.glassBorder),
      ),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final loc = items[index];
          return ListTile(
            title: Text(loc.name, style: AppTheme.labelSmall),
            dense: true,
            onTap: () => onSelect(loc),
          );
        },
      ),
    );
  }

  // Dark mode map style
  final String _mapStyleDark = '''
[
  { "elementType": "geometry", "stylers": [{"color": "#0a0a0a"}] },
  { "elementType": "labels.text.fill", "stylers": [{"color": "#757575"}] },
  { "elementType": "labels.text.stroke", "stylers": [{"color": "#212121"}] },
  { "featureType": "administrative", "elementType": "geometry", "stylers": [{"color": "#757575"}] },
  { "featureType": "poi", "elementType": "geometry", "stylers": [{"color": "#181818"}] },
  { "featureType": "road", "elementType": "geometry.fill", "stylers": [{"color": "#2c2c2c"}] },
  { "featureType": "road", "elementType": "labels.text.fill", "stylers": [{"color": "#8a8a8a"}] },
  { "featureType": "water", "elementType": "geometry", "stylers": [{"color": "#000000"}] }
]
''';

  // Light mode map style
  final String _mapStyleLight = '''
[
  { "elementType": "geometry", "stylers": [{"color": "#f5f5f5"}] },
  { "elementType": "labels.text.fill", "stylers": [{"color": "#616161"}] },
  { "elementType": "labels.text.stroke", "stylers": [{"color": "#f5f5f5"}] },
  { "featureType": "administrative.land_parcel", "elementType": "labels.text.fill", "stylers": [{"color": "#bdbdbd"}] },
  { "featureType": "poi", "elementType": "geometry", "stylers": [{"color": "#eeeeee"}] },
  { "featureType": "road", "elementType": "geometry", "stylers": [{"color": "#ffffff"}] },
  { "featureType": "water", "elementType": "geometry", "stylers": [{"color": "#c9c9c9"}] }
]
''';

  Future<int?> _showPassengerCountDialog() async {
    int count = 1;
    return showDialog<int>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: AppTheme.bgSurface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text("How many passengers?", style: AppTheme.headlineMedium),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("We'll suggest the best EV based on your group size.", 
                style: AppTheme.bodySmall.copyWith(color: AppTheme.textMuted)),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Iconsax.minus_cirlce, color: AppTheme.primary),
                    onPressed: () => setDialogState(() => count = (count > 1 ? count - 1 : 1)),
                  ),
                  const SizedBox(width: 20),
                  Text("$count", style: AppTheme.displaySmall),
                  const SizedBox(width: 20),
                  IconButton(
                    icon: const Icon(Iconsax.add_circle, color: AppTheme.primary),
                    onPressed: () => setDialogState(() => count = (count < 8 ? count + 1 : 8)),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: AppTheme.textMuted)),
            ),
            NeonButton(
              label: "Find EVs",
              width: 120,
              onPressed: () => Navigator.pop(context, count),
            ),
          ],
        ),
      ),
    );
  }
}
