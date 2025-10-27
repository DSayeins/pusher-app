import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:pusher_app/cores/constantes/env.dart';
import 'package:pusher_app/cores/models/transaction.dart';

class TransactionService {
  static void run(Transaction transaction) async {
    // Implementation of transaction service
    final uri = Uri.parse('http://pusher-backend.test/api/transaction/store');

    final response = await http.post(
      uri,
      body: jsonEncode(transaction.toMap()),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      // ignore: avoid_print
      print('Transaction successful: ${response.body}');
    } else {
      final message = jsonDecode(response.body);
      // ignore: avoid_print
      print('Transaction failed: ${response.statusCode}\nMessage: $message');
    }
  }

  static void test() async {
    final uri = Uri.parse('http://pusher-backend.test/api/test');

    final response = await http.get(
      uri,
      headers: {'Accept': 'application/json', 'authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      // ignore: avoid_print
      print('Transaction successful: ${response.body}');
    } else {
      final body = jsonDecode(response.body);
      // ignore: avoid_print
      print(
        'Transaction failed: ${response.statusCode} \n Message: ${body['message']}',
      );
    }
  }
}
