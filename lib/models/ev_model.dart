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
  final double rentalPriceHr;
  final double rentalPriceKm;
  final int passengerCapacity; // Added capacity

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
    required this.rentalPriceHr,
    required this.rentalPriceKm,
    required this.passengerCapacity,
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
    rentalPriceHr: 450.0,
    rentalPriceKm: 12.0,
    passengerCapacity: 5,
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
    rentalPriceHr: 550.0,
    rentalPriceKm: 15.0,
    passengerCapacity: 5,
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
    rentalPriceHr: 1200.0,
    rentalPriceKm: 25.0,
    passengerCapacity: 5,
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
    rentalPriceHr: 800.0,
    rentalPriceKm: 18.0,
    passengerCapacity: 5,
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
    rentalPriceHr: 1500.0,
    rentalPriceKm: 30.0,
    passengerCapacity: 4,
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
    rentalPriceHr: 350.0,
    rentalPriceKm: 10.0,
    passengerCapacity: 4,
  ),
  EVModel(
    id: '7',
    brand: 'BYD',
    model: 'M3',
    variant: 'Passenger MPV',
    rangeKm: 300,
    batteryKwh: 44.9,
    chargingTimeMin: 90,
    priceInLakh: 25.00,
    imageUrl: 'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=600',
    connectors: ['Type2', 'CCS2'],
    topSpeedKmh: 110,
    zeroToHundred: 12.0,
    highlights: ['7-Seater layout', 'Sliding doors', 'Large cargo space'],
    segment: 'suv',
    rentalPriceHr: 900.0,
    rentalPriceKm: 20.0,
    passengerCapacity: 7,
  ),
];

class RechargeCouponModel {
  final String code;
  final String description;
  final double discountValue;
  final bool isPercentage;

  const RechargeCouponModel({
    required this.code,
    required this.description,
    required this.discountValue,
    required this.isPercentage,
  });

  double calculateDiscount(double amount) {
    if (isPercentage) {
      return (amount * discountValue) / 100;
    }
    return discountValue;
  }

  static const List<RechargeCouponModel> staticCoupons = [
    RechargeCouponModel(
      code: 'FIRST50',
      description: '50% off on your first recharge',
      discountValue: 50,
      isPercentage: true,
    ),
    RechargeCouponModel(
      code: 'ELIXER20',
      description: 'Get 20% cashback equivalent discount',
      discountValue: 20,
      isPercentage: true,
    ),
    RechargeCouponModel(
      code: 'SAVE100',
      description: 'Flat ₹100 off on recharges above ₹500',
      discountValue: 100,
      isPercentage: false,
    ),
  ];
}
