class BookingModel {
  final String id;
  final String userId;
  final String stationId;
  final String stationName;
  final DateTime date;
  final String timeSlot;
  final String status; // reserved | paid | completed | cancelled
  final double amount;
  final String? evId; // If it's a rental booking
  final String? evName;

  BookingModel({
    required this.id,
    required this.userId,
    required this.stationId,
    required this.stationName,
    required this.date,
    required this.timeSlot,
    required this.status,
    required this.amount,
    this.evId,
    this.evName,
  });

  factory BookingModel.fromFirestore(Map<String, dynamic> data, String id) {
    return BookingModel(
      id: id,
      userId: data['userId'] ?? '',
      stationId: data['stationId'] ?? '',
      stationName: data['stationName'] ?? '',
      date: (data['date'] as DateTime),
      timeSlot: data['timeSlot'] ?? '',
      status: data['status'] ?? 'reserved',
      amount: (data['amount'] ?? 0.0).toDouble(),
      evId: data['evId'],
      evName: data['evName'],
    );
  }

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'stationId': stationId,
        'stationName': stationName,
        'date': date,
        'timeSlot': timeSlot,
        'status': status,
        'amount': amount,
        'evId': evId,
        'evName': evName,
      };
}
