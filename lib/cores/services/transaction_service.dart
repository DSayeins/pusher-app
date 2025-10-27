import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:pusher_app/cores/models/transaction.dart';

class TransactionService {
  void run(Transaction transaction) async {
    // Implementation of transaction service
    final uri = Uri.parse('http://pusher-backend.test/transactions/store');

    final response = await http.post(
      uri,
      body: jsonEncode(transaction.toMap()),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'authorization':
            'Bearer 2|NE0eYHhzuWVIRsoBfcGsAZX2dJDK2B8vHNUagxtbf8afebd5',
      },
    );

    if (response.statusCode == 200) {
      // ignore: avoid_print
      print('Transaction successful: ${response.body}');
    } else {
      // ignore: avoid_print
      print('Transaction failed: ${response.statusCode}');
    }
  }
}
