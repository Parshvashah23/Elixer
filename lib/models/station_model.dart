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
  final double pricePerHr;
  final double pricePerKm;
  final List<String> supportedVehicles;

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
    required this.pricePerHr,
    required this.pricePerKm,
    required this.supportedVehicles,
  });

  factory StationModel.fromFirestore(DocumentSnapshot doc) {
    return StationModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
  }

  factory StationModel.fromMap(Map<String, dynamic> data, String id) {
    return StationModel(
      id: id,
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
      pricePerHr: (data['pricePerHr'] ?? 0.0).toDouble(),
      pricePerKm: (data['pricePerKm'] ?? 0.0).toDouble(),
      supportedVehicles: List<String>.from(data['supportedVehicles'] ?? []),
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
        'pricePerHr': pricePerHr,
        'pricePerKm': pricePerKm,
        'supportedVehicles': supportedVehicles,
      };

  bool get isAvailable => status == 'available' && availableSlots > 0;

  static List<StationModel> get allStations => sampleStations
      .asMap()
      .entries
      .map((e) => StationModel.fromMap(e.value, 'station_${e.key}'))
      .toList();
}

// Static Baseline (30 Stations)
List<Map<String, dynamic>> sampleStations = [
  // SOUTH MUMBAI
  {
    'name': 'Elixer — Colaba Gateway',
    'address': 'Apollo Bandar, Colaba, Mumbai 400001',
    'lat': 18.9220, 'lng': 72.8347,
    'status': 'available', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 15.0, 'pricePerHr': 200.0, 'pricePerKm': 20.0,
    'totalSlots': 4, 'availableSlots': 2, 'rating': 4.8, 'hasFastCharging': true,
    'supportedVehicles': ['Tesla', 'Mini Cooper SE', 'Mercedes EQS'],
  },
  {
    'name': 'Elixer — Nariman Point',
    'address': 'Marine Drive, Nariman Point, Mumbai 400021',
    'lat': 18.9260, 'lng': 72.8230,
    'status': 'busy', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 14.5, 'pricePerHr': 190.0, 'pricePerKm': 19.0,
    'totalSlots': 6, 'availableSlots': 0, 'rating': 4.6, 'hasFastCharging': true,
    'supportedVehicles': ['BMW i4', 'Audi e-tron'],
  },
  {
    'name': 'Elixer — Churchgate Station',
    'address': 'Maharshi Karve Rd, Churchgate, Mumbai 400020',
    'lat': 18.9345, 'lng': 72.8271,
    'status': 'available', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 14.0, 'pricePerHr': 180.0, 'pricePerKm': 18.0,
    'totalSlots': 5, 'availableSlots': 3, 'rating': 4.5, 'hasFastCharging': true,
    'supportedVehicles': ['Tata Nexon', 'MG ZS EV'],
  },
  {
    'name': 'Elixer — Byculla East',
    'address': 'Lower Parel, Byculla, Mumbai 400027',
    'lat': 18.9800, 'lng': 72.8300,
    'status': 'available', 'connectors': ['Type2'],
    'pricePerUnit': 11.5, 'pricePerHr': 140.0, 'pricePerKm': 14.0,
    'totalSlots': 4, 'availableSlots': 3, 'rating': 4.2, 'hasFastCharging': false,
    'supportedVehicles': ['Mahindra eVerito'],
  },
  
  // CENTRAL & SOUTH-CENTRAL
  {
    'name': 'Elixer — Worli Sea Face',
    'address': 'Worli, Mumbai, MH 400030',
    'lat': 19.0176, 'lng': 72.8166,
    'status': 'available', 'connectors': ['CCS2', 'CHAdeMO'],
    'pricePerUnit': 14.5, 'pricePerHr': 210.0, 'pricePerKm': 21.0,
    'totalSlots': 8, 'availableSlots': 5, 'rating': 4.7, 'hasFastCharging': true,
    'supportedVehicles': ['Tesla', 'Kia EV6'],
  },
  {
    'name': 'Elixer — Dadar TT',
    'address': 'Khodadad Circle, Dadar, Mumbai 400014',
    'lat': 19.0178, 'lng': 72.8478,
    'status': 'available', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 12.0, 'pricePerHr': 150.0, 'pricePerKm': 15.0,
    'totalSlots': 6, 'availableSlots': 2, 'rating': 4.3, 'hasFastCharging': false,
    'supportedVehicles': ['Tata Nexon'],
  },
  {
    'name': 'Elixer — Parel Station',
    'address': 'Parel, Mumbai 400012',
    'lat': 18.9900, 'lng': 72.8400,
    'status': 'busy', 'connectors': ['Type2'],
    'pricePerUnit': 11.0, 'pricePerHr': 130.0, 'pricePerKm': 13.0,
    'totalSlots': 4, 'availableSlots': 0, 'rating': 4.0, 'hasFastCharging': false,
    'supportedVehicles': ['Tata Tiago'],
  },
  {
    'name': 'Elixer — Mahim Junction',
    'address': 'Mahim, Mumbai 400016',
    'lat': 19.0350, 'lng': 72.8400,
    'status': 'available', 'connectors': ['CCS2'],
    'pricePerUnit': 12.5, 'pricePerHr': 160.0, 'pricePerKm': 16.0,
    'totalSlots': 5, 'availableSlots': 4, 'rating': 4.4, 'hasFastCharging': true,
    'supportedVehicles': ['Hyundai Kona'],
  },
  {
    'name': 'Elixer — Sion Hub',
    'address': 'Sion, Mumbai 400022',
    'lat': 19.0390, 'lng': 72.8619,
    'status': 'available', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 11.2, 'pricePerHr': 140.0, 'pricePerKm': 14.0,
    'totalSlots': 6, 'availableSlots': 5, 'rating': 4.2, 'hasFastCharging': false,
    'supportedVehicles': ['Tata Nexon'],
  },
  {
    'name': 'Elixer — Wadala Truck Terminal',
    'address': 'Wadala, Mumbai 400037',
    'lat': 19.0210, 'lng': 72.8710,
    'status': 'available', 'connectors': ['GB/T', 'CCS2'],
    'pricePerUnit': 10.5, 'pricePerHr': 120.0, 'pricePerKm': 12.0,
    'totalSlots': 12, 'availableSlots': 10, 'rating': 4.1, 'hasFastCharging': true,
    'supportedVehicles': ['Mahindra eSupro'],
  },

  // WESTERN SUBURBS
  {
    'name': 'Elixer — BKC Business Hub',
    'address': 'G Block, Bandra Kurla Complex, Mumbai 400051',
    'lat': 19.0607, 'lng': 72.8644,
    'status': 'available', 'connectors': ['CCS2', 'Type2', 'DC Fast'],
    'pricePerUnit': 16.0, 'pricePerHr': 250.0, 'pricePerKm': 25.0,
    'totalSlots': 20, 'availableSlots': 12, 'rating': 4.9, 'hasFastCharging': true,
    'supportedVehicles': ['Tesla', 'Porsche Taycan', 'BMW iX'],
  },
  {
    'name': 'Elixer — Bandra Reclamation',
    'address': 'Bandra West, Mumbai 400050',
    'lat': 19.0550, 'lng': 72.8250,
    'status': 'available', 'connectors': ['CCS2'],
    'pricePerUnit': 13.5, 'pricePerHr': 170.0, 'pricePerKm': 17.0,
    'totalSlots': 8, 'availableSlots': 6, 'rating': 4.7, 'hasFastCharging': true,
    'supportedVehicles': ['Tesla', 'Jaguar I-PACE'],
  },
  {
    'name': 'Elixer — Santacruz Airport',
    'address': 'Domestic Terminal, Santacruz, Mumbai 400099',
    'lat': 19.0880, 'lng': 72.8550,
    'status': 'busy', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 14.0, 'pricePerHr': 180.0, 'pricePerKm': 18.0,
    'totalSlots': 6, 'availableSlots': 0, 'rating': 4.5, 'hasFastCharging': true,
    'supportedVehicles': ['Hyundai IONIQ 5'],
  },
  {
    'name': 'Elixer — Juhu Tara Rd',
    'address': 'Juhu Beach, Mumbai 400049',
    'lat': 19.1000, 'lng': 72.8267,
    'status': 'available', 'connectors': ['Type2'],
    'pricePerUnit': 12.8, 'pricePerHr': 160.0, 'pricePerKm': 16.0,
    'totalSlots': 4, 'availableSlots': 2, 'rating': 4.3, 'hasFastCharging': false,
    'supportedVehicles': ['Tata Nexon'],
  },
  {
    'name': 'Elixer — Andheri West Metro',
    'address': 'Andheri West, Mumbai 400053',
    'lat': 19.1197, 'lng': 72.8361,
    'status': 'available', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 13.0, 'pricePerHr': 160.0, 'pricePerKm': 16.0,
    'totalSlots': 10, 'availableSlots': 5, 'rating': 4.6, 'hasFastCharging': true,
    'supportedVehicles': ['MG ZS EV'],
  },
  {
    'name': 'Elixer — Jogeshwari Hub',
    'address': 'JVLR Junction, Jogeshwari, Mumbai 400060',
    'lat': 19.1350, 'lng': 72.8500,
    'status': 'available', 'connectors': ['CCS2'],
    'pricePerUnit': 11.5, 'pricePerHr': 140.0, 'pricePerKm': 14.0,
    'totalSlots': 6, 'availableSlots': 4, 'rating': 4.1, 'hasFastCharging': false,
    'supportedVehicles': ['Tata Tiago'],
  },
  {
    'name': 'Elixer — Goregaon Film City',
    'address': 'Film City Road, Goregaon East, Mumbai 400063',
    'lat': 19.1634, 'lng': 72.8837,
    'status': 'busy', 'connectors': ['Type2'],
    'pricePerUnit': 12.2, 'pricePerHr': 150.0, 'pricePerKm': 15.0,
    'totalSlots': 4, 'availableSlots': 0, 'rating': 4.4, 'hasFastCharging': false,
    'supportedVehicles': ['Mahindra XUV400'],
  },
  {
    'name': 'Elixer — Malad Infinity Mall',
    'address': 'Malad West, Mumbai 400064',
    'lat': 19.1861, 'lng': 72.8485,
    'status': 'available', 'connectors': ['CCS2', 'CHAdeMO'],
    'pricePerUnit': 13.2, 'pricePerHr': 165.0, 'pricePerKm': 16.5,
    'totalSlots': 12, 'availableSlots': 7, 'rating': 4.8, 'hasFastCharging': true,
    'supportedVehicles': ['Tesla', 'Mini Cooper'],
  },
  {
    'name': 'Elixer — Kandivali West Hub',
    'address': 'Link Rd, Kandivali, Mumbai 400067',
    'lat': 19.2045, 'lng': 72.8522,
    'status': 'available', 'connectors': ['CCS2'],
    'pricePerUnit': 11.8, 'pricePerHr': 140.0, 'pricePerKm': 14.0,
    'totalSlots': 6, 'availableSlots': 3, 'rating': 4.2, 'hasFastCharging': false,
    'supportedVehicles': ['Tata Nexon'],
  },
  {
    'name': 'Elixer — Borivali National Park',
    'address': 'Western Express Hwy, Borivali East, Mumbai 400066',
    'lat': 19.2307, 'lng': 72.8567,
    'status': 'available', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 12.5, 'pricePerHr': 155.0, 'pricePerKm': 15.5,
    'totalSlots': 10, 'availableSlots': 4, 'rating': 4.7, 'hasFastCharging': true,
    'supportedVehicles': ['Tesla', 'Tata Nexon'],
  },

  // EASTERN SUBURBS & THANE
  {
    'name': 'Elixer — Ghatkopar Retail Hub',
    'address': 'LBS Marg, Ghatkopar West, Mumbai 400086',
    'lat': 19.0860, 'lng': 72.9080,
    'status': 'available', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 12.0, 'pricePerHr': 150.0, 'pricePerKm': 15.0,
    'totalSlots': 8, 'availableSlots': 6, 'rating': 4.5, 'hasFastCharging': true,
    'supportedVehicles': ['Hyundai Kona'],
  },
  {
    'name': 'Elixer — Vikhroli Godrej One',
    'address': 'Eastern Express Hwy, Vikhroli, Mumbai 400079',
    'lat': 19.1100, 'lng': 72.9300,
    'status': 'available', 'connectors': ['CCS2'],
    'pricePerUnit': 14.0, 'pricePerHr': 180.0, 'pricePerKm': 18.0,
    'totalSlots': 12, 'availableSlots': 8, 'rating': 4.8, 'hasFastCharging': true,
    'supportedVehicles': ['Tesla', 'Audi e-tron'],
  },
  {
    'name': 'Elixer — Kanjurmarg Station',
    'address': 'Kanjurmarg East, Mumbai 400042',
    'lat': 19.1280, 'lng': 72.9460,
    'status': 'busy', 'connectors': ['Type2'],
    'pricePerUnit': 11.2, 'pricePerHr': 135.0, 'pricePerKm': 13.5,
    'totalSlots': 4, 'availableSlots': 0, 'rating': 4.0, 'hasFastCharging': false,
    'supportedVehicles': ['Tata Tiago'],
  },
  {
    'name': 'Elixer — Bhandup Hub',
    'address': 'Bhandup West, Mumbai 400078',
    'lat': 19.1450, 'lng': 72.9350,
    'status': 'available', 'connectors': ['CCS2'],
    'pricePerUnit': 11.8, 'pricePerHr': 145.0, 'pricePerKm': 14.5,
    'totalSlots': 6, 'availableSlots': 4, 'rating': 4.3, 'hasFastCharging': false,
    'supportedVehicles': ['Mahindra XUV400'],
  },
  {
    'name': 'Elixer — Mulund Check Naka',
    'address': 'LBS Rd, Mulund West, Mumbai 400080',
    'lat': 19.1750, 'lng': 72.9560,
    'status': 'available', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 12.0, 'pricePerHr': 150.0, 'pricePerKm': 15.0,
    'totalSlots': 15, 'availableSlots': 11, 'rating': 4.6, 'hasFastCharging': true,
    'supportedVehicles': ['Tesla', 'Tata Nexon'],
  },
  {
    'name': 'Elixer — Thane Teen Haath Naka',
    'address': 'EEH, Thane 400602',
    'lat': 19.1895, 'lng': 72.9645,
    'status': 'available', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 13.5, 'pricePerHr': 180.0, 'pricePerKm': 18.0,
    'totalSlots': 10, 'availableSlots': 6, 'rating': 4.7, 'hasFastCharging': true,
    'supportedVehicles': ['BMW iX', 'Hyundai IONIQ 5'],
  },

  // NAVI MUMBAI
  {
    'name': 'Elixer — Vashi Inorbit',
    'address': 'Vashi Sector 30, Navi Mumbai 400703',
    'lat': 19.0745, 'lng': 73.0035,
    'status': 'available', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 13.0, 'pricePerHr': 165.0, 'pricePerKm': 16.5,
    'totalSlots': 12, 'availableSlots': 8, 'rating': 4.9, 'hasFastCharging': true,
    'supportedVehicles': ['Tesla', 'MG ZS EV'],
  },
  {
    'name': 'Elixer — Nerul Station Hub',
    'address': 'Nerul Sector 21, Navi Mumbai 400706',
    'lat': 19.0330, 'lng': 73.0163,
    'status': 'available', 'connectors': ['CCS2'],
    'pricePerUnit': 11.5, 'pricePerHr': 140.0, 'pricePerKm': 14.0,
    'totalSlots': 8, 'availableSlots': 5, 'rating': 4.4, 'hasFastCharging': false,
    'supportedVehicles': ['Tata Nexon'],
  },
  {
    'name': 'Elixer — Belapur CBD',
    'address': 'Belapur Sector 11, Navi Mumbai 400614',
    'lat': 19.0178, 'lng': 73.0401,
    'status': 'available', 'connectors': ['CCS2', 'Type2'],
    'pricePerUnit': 12.5, 'pricePerHr': 160.0, 'pricePerKm': 16.0,
    'totalSlots': 10, 'availableSlots': 6, 'rating': 4.6, 'hasFastCharging': true,
    'supportedVehicles': ['Kia EV6'],
  },
  {
    'name': 'Elixer — Kharghar Central Park',
    'address': 'Sector 23, Kharghar, Navi Mumbai 410210',
    'lat': 19.0550, 'lng': 73.0780,
    'status': 'available', 'connectors': ['Type2'],
    'pricePerUnit': 11.0, 'pricePerHr': 130.0, 'pricePerKm': 13.0,
    'totalSlots': 6, 'availableSlots': 4, 'rating': 4.2, 'hasFastCharging': false,
    'supportedVehicles': ['Tata Tiago'],
  },
];
