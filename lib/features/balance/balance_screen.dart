import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class BalanceScreen extends StatefulWidget {
  const BalanceScreen({super.key});

  @override
  State<BalanceScreen> createState() => _BalanceScreenState();
}

class _BalanceScreenState extends State<BalanceScreen> {
  late WebSocketChannel wsc;
  int amount = 0;

  @override
  void initState() {
    super.initState();
    try {
      final uri = Uri.parse(
        "ws://127.0.0.1:8080/app/25mqup6ienpxsk7s8cec?protocol=7&client=flutter",
      );

      wsc = WebSocketChannel.connect(uri);

      wsc.stream.listen((message) {
        final decode = jsonDecode(message);

        // ignore: avoid_print
        print(decode);
      });
    } on WebSocketException catch (e) {
      // ignore: avoid_print
      print("Error initializing WebSocket: $e");
    }
  }

  @override
  void dispose() {
    super.dispose();
    wsc.sink.close();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(border: Border.all()),
      child: Row(
        children: [
          const Text(
            "Balance actuelle:",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 10),
          Text(
            "\$$amount",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
