import 'package:google_maps_flutter/google_maps_flutter.dart';

class PopularLocation {
  final String name;
  final LatLng position;

  const PopularLocation(this.name, this.position);
}

const List<PopularLocation> mumbaiPopularLocations = [
  PopularLocation("Mira Road", LatLng(19.2813, 72.8557)),
  PopularLocation("Bhayandar", LatLng(19.2982, 72.8354)),
  PopularLocation("Borivali West", LatLng(19.2494, 72.8492)),
  PopularLocation("Kandivali East", LatLng(19.2104, 72.8722)),
  PopularLocation("Malad West", LatLng(19.1861, 72.8485)),
  PopularLocation("Goregaon East", LatLng(19.1634, 72.8837)),
  PopularLocation("Andheri East", LatLng(19.1136, 72.8697)),
  PopularLocation("Bandra West", LatLng(19.0596, 72.8295)),
  PopularLocation("Dadar", LatLng(19.0256, 72.8398)),
  PopularLocation("Worli Sea Face", LatLng(19.0006, 72.8166)),
  PopularLocation("Colaba", LatLng(18.9220, 72.8347)),
  PopularLocation("Powai", LatLng(19.1176, 72.9060)),
  PopularLocation("Ghatkopar East", LatLng(19.0800, 72.9100)),
  PopularLocation("Thane City", LatLng(19.2000, 72.9700)),
  PopularLocation("Mulund West", LatLng(19.1700, 72.9500)),
  PopularLocation("Chembur", LatLng(19.0600, 72.9000)),
  PopularLocation("Navi Mumbai", LatLng(19.0700, 73.0000)),
  PopularLocation("Nariman Point", LatLng(18.9256, 72.8242)),
  PopularLocation("Juhu Beach", LatLng(19.0988, 72.8264)),
  PopularLocation("Siddhivinayak Temple", LatLng(19.0170, 72.8302)),
];
