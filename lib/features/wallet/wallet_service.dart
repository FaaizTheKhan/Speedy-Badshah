import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/models/wallet_transaction.dart';

class WalletService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const double platformCommissionRate = 0.15; // 15%
  static const double negativeThreshold = -500.0; // Rs. 500 max negative allowed

  Future<void> processOrderCompletion({
    required String captainId,
    required String orderId,
    required double totalBill,
  }) async {
    // 1. Calculate commission
    final double commissionCut = totalBill * platformCommissionRate;

    // 2. Perform transactional update
    await _firestore.runTransaction((transaction) async {
      final captainRef = _firestore.collection('captains').doc(captainId);
      final captainDoc = await transaction.get(captainRef);

      if (!captainDoc.exists) return;

      double currentWalletBalance = (captainDoc.data()?['walletBalance'] ?? 0.0).toDouble();
      double currentCodCollected = (captainDoc.data()?['cashOnDeliveryCollected'] ?? 0.0).toDouble();

      // Deduct commission from the wallet balance
      currentWalletBalance -= commissionCut;
      // Increment the COD cash the captain is holding
      currentCodCollected += totalBill;

      // Update captain ledger
      transaction.update(captainRef, {
        'walletBalance': currentWalletBalance,
        'cashOnDeliveryCollected': currentCodCollected,
      });

      // Write transaction history
      final transRef = _firestore.collection('wallet_transactions').doc();
      final walletTrans = WalletTransaction(
        id: transRef.id,
        captainId: captainId,
        amount: -commissionCut,
        type: 'commission_deduction',
        timestamp: DateTime.now(),
        orderId: orderId,
      );

      transaction.set(transRef, walletTrans.toJson());
    });
  }

  Future<bool> canAcceptOrders(String captainId) async {
    final doc = await _firestore.collection('captains').doc(captainId).get();
    if (doc.exists && doc.data() != null) {
      double currentWalletBalance = (doc.data()!['walletBalance'] ?? 0.0).toDouble();
      return currentWalletBalance >= negativeThreshold;
    }
    return false;
  }
}
