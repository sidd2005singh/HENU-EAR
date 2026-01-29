import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../models/user.dart';

class PaymentService {
  late Razorpay _razorpay;
  Function(bool success, String message)? onPaymentResult;
  
  void initialize() {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }
  
  void dispose() {
    _razorpay.clear();
  }
  
  // Start payment for premium subscription
  Future<void> startPremiumPayment({
    required UserModel user,
    required Function(bool, String) callback,
  }) async {
    onPaymentResult = callback;
    
    var options = {
      'key': AppConstants.razorpayKey,
      'amount': (AppConstants.subscriptionPrice * 100).toInt(), // Convert to paise
      'currency': AppConstants.currency,
      'name': AppConstants.appName,
      'description': 'Premium Subscription - Unlimited Queries',
      'prefill': {
        'contact': user.mobile,
        'email': user.email,
      },
      'theme': {
        'color': '#CE8596', // Rose color
      },
    };
    
    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Razorpay Error: $e');
      onPaymentResult?.call(false, 'Payment failed: $e');
    }
  }
  
  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    debugPrint('Payment Success: ${response.paymentId}');
    onPaymentResult?.call(true, 'Payment successful! You are now a premium member.');
  }
  
  void _handlePaymentError(PaymentFailureResponse response) {
    debugPrint('Payment Error: ${response.code} - ${response.message}');
    onPaymentResult?.call(false, 'Payment failed: ${response.message}');
  }
  
  void _handleExternalWallet(ExternalWalletResponse response) {
    debugPrint('External Wallet: ${response.walletName}');
  }
  
  // Activate premium for user
  Future<UserModel> activatePremium(UserModel user) async {
    return user.copyWith(
      isPremium: true,
      premiumExpiryDate: DateTime.now().add(Duration(days: 365)), // 1 year
    );
  }
  
  // Check if free trial is available
  bool canUseFreeApp(UserModel user) {
    // Demo user gets free access
    if (user.email == 'sidd9352@henuear.com') {
      return true;
    }
    
    // Premium users get free access
    if (user.isPremium && 
        user.premiumExpiryDate != null &&
        user.premiumExpiryDate!.isAfter(DateTime.now())) {
      return true;
    }
    
    return false;
  }
}

final paymentService = PaymentService();