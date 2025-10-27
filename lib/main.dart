import 'package:flutter/material.dart';
import 'package:pusher_app/features/balance/balance_screen.dart';
import 'package:pusher_app/features/transaction/transaction_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            children: [
              BalanceScreen(),
              SizedBox(height: 10),
              Expanded(child: TransactionScreen()),
            ],
          ),
        ),
      ),
    );
  }
}
