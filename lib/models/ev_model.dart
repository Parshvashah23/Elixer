class EVModel {
  final String id;
  final String brand;
  final String model;
  final String variant;
  final int rangeKm;
  final double batteryKwh;
  final int chargingTimeMin; // 10–80% DC fast charge
  final double priceInLakh;
  final String imageUrl;
  final List<String> connectors;
  final int topSpeedKmh;
  final double zeroToHundred; // seconds
  final List<String> highlights;
  final String segment; // hatchback | sedan | suv | luxury

  EVModel({
    required this.id,
    required this.brand,
    required this.model,
    required this.variant,
    required this.rangeKm,
    required this.batteryKwh,
    required this.chargingTimeMin,
    required this.priceInLakh,
    required this.imageUrl,
    required this.connectors,
    required this.topSpeedKmh,
    required this.zeroToHundred,
    required this.highlights,
    required this.segment,
  });
}

final List<EVModel> evCatalog = [
  EVModel(
    id: '1',
    brand: 'Tata',
    model: 'Nexon EV',
    variant: 'Max LR',
    rangeKm: 465,
    batteryKwh: 40.5,
    chargingTimeMin: 56,
    priceInLakh: 19.99,
    imageUrl: 'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?w=600',
    connectors: ['CCS2', 'Type2'],
    topSpeedKmh: 140,
    zeroToHundred: 8.9,
    highlights: ['Longest range in segment', 'IP67 battery', 'Ziptron tech'],
    segment: 'suv',
  ),
  EVModel(
    id: '2',
    brand: 'MG',
    model: 'ZS EV',
    variant: 'Excite Pro',
    rangeKm: 461,
    batteryKwh: 50.3,
    chargingTimeMin: 60,
    priceInLakh: 22.88,
    imageUrl: 'https://images.unsplash.com/photo-1617788138017-80ad40651399?w=600',
    connectors: ['CCS2', 'Type2', 'CHAdeMO'],
    topSpeedKmh: 175,
    zeroToHundred: 8.5,
    highlights: ['Panoramic sunroof', 'Level 2 ADAS', 'Smart connectivity'],
    segment: 'suv',
  ),
  EVModel(
    id: '3',
    brand: 'Hyundai',
    model: 'IONIQ 5',
    variant: 'AWD',
    rangeKm: 385,
    batteryKwh: 72.6,
    chargingTimeMin: 18,
    priceInLakh: 46.05,
    imageUrl: 'https://images.unsplash.com/photo-1619767886558-efdc259cde1a?w=600',
    connectors: ['CCS2', 'Type2'],
    topSpeedKmh: 185,
    zeroToHundred: 5.1,
    highlights: ['800V ultra-fast charging', 'V2L technology', 'Pixel lighting'],
    segment: 'suv',
  ),
  EVModel(
    id: '4',
    brand: 'BYD',
    model: 'Atto 3',
    variant: 'Extended Range',
    rangeKm: 521,
    batteryKwh: 60.5,
    chargingTimeMin: 50,
    priceInLakh: 33.99,
    imageUrl: 'https://images.unsplash.com/photo-1632245889029-e406faaa34cd?w=600',
    connectors: ['CCS2', 'Type2'],
    topSpeedKmh: 160,
    zeroToHundred: 7.3,
    highlights: ['Blade Battery safety', '5-star NCAP', 'Biomimetic interior'],
    segment: 'suv',
  ),
  EVModel(
    id: '5',
    brand: 'Kia',
    model: 'EV6',
    variant: 'GT Line AWD',
    rangeKm: 708,
    batteryKwh: 77.4,
    chargingTimeMin: 18,
    priceInLakh: 65.90,
    imageUrl: 'https://images.unsplash.com/photo-1659266994017-16b9e87000ad?w=600',
    connectors: ['CCS2', 'Type2'],
    topSpeedKmh: 185,
    zeroToHundred: 5.2,
    highlights: ['E-GMP platform', 'V2L + V2G', 'Augmented reality cluster'],
    segment: 'luxury',
  ),
  EVModel(
    id: '6',
    brand: 'Tata',
    model: 'Tiago EV',
    variant: 'Long Range',
    rangeKm: 315,
    batteryKwh: 24.0,
    chargingTimeMin: 57,
    priceInLakh: 10.99,
    imageUrl: 'https://images.unsplash.com/photo-1580274455191-1c62238fa333?w=600',
    connectors: ['CCS2', 'Type2'],
    topSpeedKmh: 130,
    zeroToHundred: 11.0,
    highlights: ['Most affordable EV', 'Ideal city commuter', 'AC fast charge ready'],
    segment: 'hatchback',
  ),
];
