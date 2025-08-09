import 'package:equatable/equatable.dart';
import 'dart:convert';

class CreditCard extends Equatable {
  const CreditCard({
    required this.cardHolderName,
    required this.cardNumber,
    required this.created,
    required this.expirationDate,
    required this.id,
    required this.updated,
  });

  final String? cardHolderName;
  final String? cardNumber;
  final DateTime? created;
  final DateTime? expirationDate;
  final String? id;
  final DateTime? updated;

  CreditCard copyWith({
    String? cardHolderName,
    String? cardNumber,
    DateTime? created,
    DateTime? expirationDate,
    String? id,
    DateTime? updated,
  }) =>
      CreditCard(
        cardHolderName: cardHolderName ?? this.cardHolderName,
        cardNumber: cardNumber ?? this.cardNumber,
        created: created ?? this.created,
        expirationDate: expirationDate ?? this.expirationDate,
        id: id ?? this.id,
        updated: updated ?? this.updated,
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "cardHolderName": cardHolderName,
        "cardNumber": cardNumber,
        "created": created!.toIso8601String(),
        "expirationDate": expirationDate!.toIso8601String(),
        "id": id,
        "updated": updated!.toIso8601String(),
      };

  @override
  List<Object?> get props => [
        cardHolderName,
        cardNumber,
        created,
        expirationDate,
        id,
        updated,
      ];
}
