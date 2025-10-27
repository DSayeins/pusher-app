import 'package:equatable/equatable.dart';

class Transaction extends Equatable {
  final int id;
  final int balanceId;
  final int amount;
  final String type;

  const Transaction({
    required this.id,
    required this.balanceId,
    required this.amount,
    required this.type,
  });

  Transaction copyWith({int? id, int? balanceId, int? amount, String? type}) {
    return Transaction(
      id: id ?? this.id,
      balanceId: balanceId ?? this.balanceId,
      amount: amount ?? this.amount,
      type: type ?? this.type,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'balance_id': balanceId,
      'amount': amount,
      'type': type,
    };
  }

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: (map['id'] ?? 0) as int,
      balanceId: (map['balance_id'] ?? 0) as int,
      amount: (map['amount'] ?? 0) as int,
      type: (map['type'] ?? '') as String,
    );
  }

  @override
  List<Object> get props => [id, balanceId, amount, type];
}
