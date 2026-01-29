import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/payment_service.dart';
import '../theme/app_theme.dart';
import 'bluetooth_screen.dart';

class PaymentScreen extends StatefulWidget {
  final UserModel user;
  const PaymentScreen({Key? key, required this.user}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  @override
  void initState() {
    super.initState();
    paymentService.initialize();
    
    // Demo user gets free access
    if (widget.user.email == 'sidd9352@henuear.com') {
      Future.delayed(Duration(seconds: 1), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => BluetoothScreen(user: widget.user)),
        );
      });
    }
  }

  void _startPayment() {
    paymentService.startPremiumPayment(
      user: widget.user,
      callback: (success, message) {
        if (success) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => BluetoothScreen(user: widget.user.copyWith(isPremium: true))),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.user.email == 'sidd9352@henuear.com') {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: Text('Choose Plan')),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Premium Access', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text('₹99/year', style: TextStyle(fontSize: 48, color: AppTheme.rose)),
            SizedBox(height: 10),
            Text('Unlimited queries', style: TextStyle(fontSize: 18)),
            SizedBox(height: 50),
            ElevatedButton(
              onPressed: _startPayment,
              child: Text('Subscribe Now'),
            ),
          ],
        ),
      ),
    );
  }
}