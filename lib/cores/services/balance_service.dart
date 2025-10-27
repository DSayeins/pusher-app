import 'dart:convert';

import 'package:web_socket_channel/web_socket_channel.dart';

class BalanceService {
  final uri = Uri.parse(
    "ws://127.0.0.1:8080/25mqup6ienpxsk7s8cec?protocol=7&client=flutter",
  );

  void connect() {
    final ws = WebSocketChannel.connect(uri);
    ws.stream.listen((message) {
      final data = jsonDecode(message);

      print(message);
    });
  }

  void dispose() {}
}
