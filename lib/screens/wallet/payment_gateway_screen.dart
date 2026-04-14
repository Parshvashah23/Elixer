import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/neon_button.dart';

import '../../services/firestore_service.dart';
import '../../models/ev_model.dart'; // Import for RechargeCouponModel

class PaymentGatewayScreen extends StatefulWidget {
  final double amount;
  const PaymentGatewayScreen({super.key, required this.amount});

  @override
  State<PaymentGatewayScreen> createState() => _PaymentGatewayScreenState();
}

class _PaymentGatewayScreenState extends State<PaymentGatewayScreen> {
  bool _isProcessing = false;
  bool _isSuccess = false;
  RechargeCouponModel? _appliedCoupon;
  final TextEditingController _couponController = TextEditingController();
  double _discountedAmount = 0;

  @override
  void initState() {
    super.initState();
    _discountedAmount = widget.amount;
  }

  void _applyCoupon(RechargeCouponModel coupon) {
    setState(() {
      _appliedCoupon = coupon;
      double discount = coupon.calculateDiscount(widget.amount);
      _discountedAmount = (widget.amount - discount).clamp(0, double.infinity);
      _couponController.text = coupon.code;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Coupon '${coupon.code}' applied!")),
    );
  }

  void _applyManualCoupon() {
    final code = _couponController.text.toUpperCase();
    final match = RechargeCouponModel.staticCoupons.firstWhere(
      (c) => c.code == code,
      orElse: () => const RechargeCouponModel(code: '', description: '', discountValue: 0, isPercentage: false),
    );

    if (match.code.isNotEmpty) {
      _applyCoupon(match);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid coupon code")),
      );
    }
  }

  void _processPayment() async {
    setState(() => _isProcessing = true);
    
    // Simulate gateway delay
    await Future.delayed(const Duration(seconds: 2));
    
    final firestore = FirestoreService();
    final upiRef = "ELXR-${DateTime.now().millisecondsSinceEpoch}";
    
    try {
      await firestore.addToWallet(_discountedAmount, upiRef);
      if (mounted) {
        setState(() {
          _isProcessing = false;
          _isSuccess = true;
        });
      }
      
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        Navigator.pop(context); // Back to plans
        Navigator.pop(context); // Back to wallet
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isProcessing = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Top-up failed: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Text("Payment", style: AppTheme.headlineLarge),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: _isSuccess 
          ? _buildSuccess()
          : _buildPaymentDetails(),
      ),
    );
  }

  Widget _buildPaymentDetails() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          // Card Preview
          GlassCard(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Iconsax.card, color: AppTheme.primary, size: 30),
                    Text(
                      "VISA", 
                      style: AppTheme.headlineMedium.copyWith(
                        fontStyle: FontStyle.italic,
                        letterSpacing: 1,
                      )
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                const Text(
                  "**** **** **** 4242", 
                  style: TextStyle(
                    color: Colors.white, 
                    fontSize: 22, 
                    letterSpacing: 2,
                    fontFamily: 'monospace'
                  )
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("CARD HOLDER", style: AppTheme.labelSmall.copyWith(color: AppTheme.textMuted)),
                        Text("GUEST USER", style: AppTheme.bodyMedium),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("EXPIRES", style: AppTheme.labelSmall.copyWith(color: AppTheme.textMuted)),
                        Text("12/28", style: AppTheme.bodyMedium),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ).animate().fadeIn().scale(begin: const Offset(0.9, 0.9)),
          
          const SizedBox(height: 32),
          
          // Coupon Section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Have a Coupon?", style: AppTheme.labelLarge),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.bgElevated,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.glassBorder),
                      ),
                      child: TextField(
                        controller: _couponController,
                        style: AppTheme.bodyMedium,
                        decoration: const InputDecoration(
                          hintText: "Enter Code",
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: 16),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  TextButton(
                    onPressed: _applyManualCoupon,
                    child: const Text("Apply", style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Static Coupons List
              SizedBox(
                height: 70,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: RechargeCouponModel.staticCoupons.length,
                  itemBuilder: (context, index) {
                    final cp = RechargeCouponModel.staticCoupons[index];
                    final isSelected = _appliedCoupon?.code == cp.code;
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: GestureDetector(
                        onTap: () => _applyCoupon(cp),
                        child: GlassCard(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          borderColor: isSelected ? AppTheme.primary : null,
                          color: isSelected ? AppTheme.primaryGlow : null,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(cp.code, style: AppTheme.labelSmall.copyWith(fontWeight: FontWeight.bold)),
                              Text(cp.isPercentage ? "${cp.discountValue}% OFF" : "₹${cp.discountValue} OFF", 
                                style: AppTheme.labelSmall.copyWith(color: AppTheme.primary, fontSize: 10)),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 48),
          
          if (_appliedCoupon != null) ...[
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 Text("Original Price", style: AppTheme.bodySmall.copyWith(color: AppTheme.textMuted)),
                 Text("₹${widget.amount.toStringAsFixed(2)}", style: AppTheme.bodySmall.copyWith(decoration: TextDecoration.lineThrough)),
               ],
             ),
             const SizedBox(height: 8),
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 Text("Discount", style: AppTheme.bodySmall.copyWith(color: AppTheme.success)),
                 Text("-₹${(widget.amount - _discountedAmount).toStringAsFixed(2)}", style: AppTheme.bodySmall.copyWith(color: AppTheme.success)),
               ],
             ),
             const Divider(color: AppTheme.glassBorder, height: 24),
          ],

          Text("Payable Amount", style: AppTheme.bodyMedium),
          const SizedBox(height: 8),
          Text("₹${_discountedAmount.toStringAsFixed(2)}", style: AppTheme.displayLarge.copyWith(color: AppTheme.primary)),
          
          const SizedBox(height: 64),
          
          NeonButton(
            label: _isProcessing ? "Processing..." : "Confirm & Pay",
            onPressed: _isProcessing ? null : _processPayment,
          ),
          
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Iconsax.lock, color: AppTheme.textMuted, size: 14),
              const SizedBox(width: 8),
              Text("Secure Encrypted Transaction", style: AppTheme.labelSmall.copyWith(color: AppTheme.textMuted)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSuccess() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Iconsax.tick_circle5, color: AppTheme.success, size: 80)
          .animate().scale(duration: 400.ms, curve: Curves.easeOutBack),
        const SizedBox(height: 24),
        Text("Payment Successful!", style: AppTheme.headlineLarge),
        const SizedBox(height: 8),
        Text("Your wallet has been topped up.", style: AppTheme.bodyMedium.copyWith(color: AppTheme.textSecondary)),
      ],
    );
  }
}
