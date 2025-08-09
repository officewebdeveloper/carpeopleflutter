import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../domain/entities/credit_card.dart';

List<CreditCardModel> creditCardListFromJson(String str) =>
    List<CreditCardModel>.from(
        json.decode(str).map((x) => CreditCardModel.fromJson(x)));

class CreditCardModel extends CreditCard {
  const CreditCardModel({
    String? cardHolderName,
    String? cardNumber,
    DateTime? created,
    DateTime? expirationDate,
    String? id,
    DateTime? updated,
  }) : super(
          cardHolderName: cardHolderName,
          cardNumber: cardNumber,
          created: created,
          expirationDate: expirationDate,
          id: id,
          updated: updated,
        );

  factory CreditCardModel.fromRawJson(String str) =>
      CreditCardModel.fromJson(json.decode(str));

  factory CreditCardModel.fromJson(Map<String, dynamic> json) =>
      CreditCardModel(
        cardHolderName: json["cardHolderName"],
        cardNumber: json["cardNumber"],
        created: TimeUtil.parse(
          json["created"] ?? DateTime.now().toIso8601String(),
        ),
        expirationDate: TimeUtil.parse(json["expirationDate"]),
        id: json["id"],
        updated: TimeUtil.parse(
          json["updated"] ?? DateTime.now().toIso8601String(),
        ),
      );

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
