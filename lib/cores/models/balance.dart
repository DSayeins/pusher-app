// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class Balance extends Equatable {
  final int id;
  final int userId;
  final int amount;

  const Balance({required this.id, required this.userId, required this.amount});

  Balance copyWith({int? id, int? userId, int? amount}) {
    return Balance(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'user_id': userId, 'amount': amount};
  }

  factory Balance.fromMap(Map<String, dynamic> map) {
    return Balance(
      id: (map['id'] ?? 0) as int,
      userId: (map['user_id'] ?? 0) as int,
      amount: (map['amount'] ?? 0) as int,
    );
  }

  @override
  List<Object> get props => [id, userId, amount];
}
