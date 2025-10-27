import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_reverb/flutter_reverb.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class BalanceScreen extends StatefulWidget {
  const BalanceScreen({super.key});

  @override
  State<BalanceScreen> createState() => _BalanceScreenState();
}

class _BalanceScreenState extends State<BalanceScreen> {
  late ReverbClient client;
  int amount = 0;

  @override
  void initState() {
    super.initState();
    try {
      client = ReverbClient(
        host: "ws://127.0.0.1:8080",
        appKey: "25mqup6ienpxsk7s8cec",
      );
    } on WebSocketException catch (e) {
      debugPrint("Error initializing WebSocket: $e");
    }
  }

  @override
  void dispose() {
    client.disconnect();
    super.dispose();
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
