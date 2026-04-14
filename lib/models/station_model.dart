import 'package:cloud_firestore/cloud_firestore.dart';

class StationModel {
  final String id;
  final String name;
  final String address;
  final double lat;
  final double lng;
  final String status; // available | busy | offline
  final List<String> connectors;
  final double pricePerUnit;
  final int totalSlots;
  final int availableSlots;
  final double rating;
  final String? imageUrl;
  final bool hasFastCharging;

  StationModel({
    required this.id,
    required this.name,
    required this.address,
    required this.lat,
    required this.lng,
    required this.status,
    required this.connectors,
    required this.pricePerUnit,
    required this.totalSlots,
    required this.availableSlots,
    required this.rating,
    this.imageUrl,
    this.hasFastCharging = false,
  });

  factory StationModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return StationModel(
      id: doc.id,
      name: data['name'] ?? '',
      address: data['address'] ?? '',
      lat: (data['lat'] ?? 0.0).toDouble(),
      lng: (data['lng'] ?? 0.0).toDouble(),
      status: data['status'] ?? 'offline',
      connectors: List<String>.from(data['connectors'] ?? []),
      pricePerUnit: (data['pricePerUnit'] ?? 0.0).toDouble(),
      totalSlots: data['totalSlots'] ?? 0,
      availableSlots: data['availableSlots'] ?? 0,
      rating: (data['rating'] ?? 0.0).toDouble(),
      imageUrl: data['imageUrl'],
      hasFastCharging: data['hasFastCharging'] ?? false,
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'address': address,
        'lat': lat,
        'lng': lng,
        'status': status,
        'connectors': connectors,
        'pricePerUnit': pricePerUnit,
        'totalSlots': totalSlots,
        'availableSlots': availableSlots,
        'rating': rating,
        'imageUrl': imageUrl,
        'hasFastCharging': hasFastCharging,
      };

  bool get isAvailable => status == 'available' && availableSlots > 0;
}

// Seed data for demo
List<Map<String, dynamic>> sampleStations = [
  {
    'name': 'Elixer Hub — Andheri East',
    'address': 'Andheri East, Mumbai, MH 400069',
    'lat': 19.1136,
    'lng': 72.8697,
    'status': 'available',
    'connectors': ['CCS2', 'CHAdeMO', 'Type2'],
    'pricePerUnit': 12.5,
    'totalSlots': 6,
    'availableSlots': 4,
    'rating': 4.7,
    'hasFastCharging': true,
  },
  {
    'name': 'Elixer Hub — Bandra',
    'address': 'Bandra West, Mumbai, MH 400050',
    'lat': 19.0596,
    'lng': 72.8295,
    'status': 'busy',
    'connectors': ['Type2', 'CCS2'],
    'pricePerUnit': 11.0,
    'totalSlots': 4,
    'availableSlots': 0,
    'rating': 4.3,
    'hasFastCharging': false,
  },
  {
    'name': 'Elixer Hub — Powai',
    'address': 'Hiranandani Gardens, Powai, MH 400076',
    'lat': 19.1176,
    'lng': 72.9060,
    'status': 'available',
    'connectors': ['CCS2', 'GB/T', 'Type2'],
    'pricePerUnit': 13.0,
    'totalSlots': 8,
    'availableSlots': 6,
    'rating': 4.9,
    'hasFastCharging': true,
  },
  {
    'name': 'Elixer Hub — Thane',
    'address': 'Majiwada, Thane West, MH 400601',
    'lat': 19.2183,
    'lng': 72.9781,
    'status': 'offline',
    'connectors': ['Type2'],
    'pricePerUnit': 10.0,
    'totalSlots': 2,
    'availableSlots': 0,
    'rating': 3.8,
    'hasFastCharging': false,
  },
];
