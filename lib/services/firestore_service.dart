import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/station_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get _uid => _auth.currentUser?.uid;

  // ─── Stations ─────────────────────────────────────────────────────────────

  Stream<List<StationModel>> stationsStream() {
    return _db.collection('stations').snapshots().map(
          (snap) => snap.docs.map(StationModel.fromFirestore).toList(),
        );
  }

  Future<StationModel?> getStation(String id) async {
    final doc = await _db.collection('stations').doc(id).get();
    if (doc.exists) return StationModel.fromFirestore(doc);
    return null;
  }

  // ─── User Data ────────────────────────────────────────────────────────────

  Stream<Map<String, dynamic>?> userDataStream() {
    if (_uid == null) return const Stream.empty();
    return _db.collection('users').doc(_uid).snapshots().map(
          (doc) => doc.data(),
        );
  }

  Future<Map<String, dynamic>?> getUserData() async {
    if (_uid == null) return null;
    final doc = await _db.collection('users').doc(_uid).get();
    return doc.data();
  }

  Future<void> updateUserData(Map<String, dynamic> data) async {
    if (_uid == null) return;
    await _db.collection('users').doc(_uid).update(data);
  }

  // ─── Wallet ───────────────────────────────────────────────────────────────

  Stream<double> walletBalanceStream() {
    if (_uid == null) return const Stream.empty();
    return _db.collection('users').doc(_uid).snapshots().map(
          (doc) => (doc.data()?['walletBalance'] ?? 0.0).toDouble(),
        );
  }

  Future<void> addToWallet(double amount, String upiRef) async {
    if (_uid == null) return;
    final batch = _db.batch();

    // Update balance
    final userRef = _db.collection('users').doc(_uid);
    batch.update(userRef, {
      'walletBalance': FieldValue.increment(amount),
    });

    // Add transaction
    final txnRef = _db.collection('users').doc(_uid).collection('transactions').doc();
    batch.set(txnRef, {
      'type': 'credit',
      'amount': amount,
      'description': 'Wallet Top-up via UPI',
      'upiRef': upiRef,
      'timestamp': FieldValue.serverTimestamp(),
    });

    await batch.commit();
  }

  Future<bool> deductFromWallet(double amount, String stationId) async {
    if (_uid == null) return false;

    return _db.runTransaction((txn) async {
      final userRef = _db.collection('users').doc(_uid);
      final userDoc = await txn.get(userRef);
      final balance = (userDoc.data()?['walletBalance'] ?? 0.0).toDouble();

      if (balance < amount) throw Exception('Insufficient balance');

      txn.update(userRef, {'walletBalance': FieldValue.increment(-amount)});
      return true;
    });
  }

  // ─── Transactions ─────────────────────────────────────────────────────────

  Stream<List<Map<String, dynamic>>> transactionsStream() {
    if (_uid == null) return const Stream.empty();
    return _db
        .collection('users')
        .doc(_uid)
        .collection('transactions')
        .orderBy('timestamp', descending: true)
        .limit(20)
        .snapshots()
        .map((snap) => snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  // ─── Sessions ─────────────────────────────────────────────────────────────

  Future<String> startSession(String stationId, double startBalance) async {
    if (_uid == null) throw Exception('Not authenticated');

    final sessionRef = _db.collection('sessions').doc();
    await sessionRef.set({
      'userId': _uid,
      'stationId': stationId,
      'startTime': FieldValue.serverTimestamp(),
      'status': 'active',
      'startBalance': startBalance,
      'kwhDelivered': 0.0,
    });

    // Update station slot count
    await _db.collection('stations').doc(stationId).update({
      'availableSlots': FieldValue.increment(-1),
    });

    return sessionRef.id;
  }

  Future<void> endSession(String sessionId, String stationId, double kwhDelivered, double cost) async {
    if (_uid == null) return;

    final batch = _db.batch();

    batch.update(_db.collection('sessions').doc(sessionId), {
      'endTime': FieldValue.serverTimestamp(),
      'status': 'completed',
      'kwhDelivered': kwhDelivered,
      'cost': cost,
    });

    batch.update(_db.collection('stations').doc(stationId), {
      'availableSlots': FieldValue.increment(1),
    });

    batch.update(_db.collection('users').doc(_uid), {
      'totalSessions': FieldValue.increment(1),
      'totalKwh': FieldValue.increment(kwhDelivered),
    });

    // Add debit transaction
    final txnRef = _db.collection('users').doc(_uid).collection('transactions').doc();
    batch.set(txnRef, {
      'type': 'debit',
      'amount': cost,
      'description': 'Charging Session',
      'sessionId': sessionId,
      'stationId': stationId,
      'kwhDelivered': kwhDelivered,
      'timestamp': FieldValue.serverTimestamp(),
    });

    await batch.commit();
  }

  // ─── Seed Sample Stations ─────────────────────────────────────────────────
  Future<void> seedSampleStations() async {
    final batch = _db.batch();
    for (final station in sampleStations) {
      final ref = _db.collection('stations').doc();
      batch.set(ref, station);
    }
    await batch.commit();
  }
}
