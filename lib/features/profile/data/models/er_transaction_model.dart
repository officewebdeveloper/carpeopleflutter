import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../domain/entities/er_transaction.dart';
import 'user_model.dart';

class ErTransactionModel extends ErTransaction {
  const ErTransactionModel({
    num? amount,
    String? amountFormatted,
    DateTime? created,
    int? gateway,
    String? gatewayTitle,
    String? id,
    int? kind,
    String? kindTitle,
    String? referenceId,
    int? status,
    String? statusTitle,
    String? stripeClientSecret,
    String? stripeIntentPaymentId,
    DateTime? updated,
    UserModel? user,
    bool? verified,
  }) : super(
          amount: amount,
          amountFormatted: amountFormatted,
          created: created,
          gateway: gateway,
          gatewayTitle: gatewayTitle,
          id: id,
          kind: kind,
          kindTitle: kindTitle,
          referenceId: referenceId,
          status: status,
          statusTitle: statusTitle,
          stripeClientSecret: stripeClientSecret,
          stripeIntentPaymentId: stripeIntentPaymentId,
          updated: updated,
          user: user,
          verified: verified,
        );

  factory ErTransactionModel.fromRawJson(String str) =>
      ErTransactionModel.fromJson(json.decode(str));

  factory ErTransactionModel.fromJson(Map<String, dynamic> json) =>
      ErTransactionModel(
        amount: json["amount"],
        amountFormatted: json["amountFormatted"],
        created:
            TimeUtil.parse(json["created"] ?? DateTime.now().toIso8601String()),
        gateway: json["gateway"],
        gatewayTitle: json["gatewayTitle"],
        id: json["id"],
        kind: json["kind"],
        kindTitle: json["kindTitle"],
        referenceId: json["referenceId"],
        status: json["status"],
        statusTitle: json["statusTitle"],
        stripeClientSecret: json["stripeClientSecret"],
        stripeIntentPaymentId: json["stripeIntentPaymentId"],
        updated:
            TimeUtil.parse(json["updated"] ?? DateTime.now().toIso8601String()),
        user: json["user"] != null ? UserModel.fromJson(json["user"]) : null,
        verified: json["verified"],
      );

  @override
  List<Object?> get props => [
        amount,
        amountFormatted,
        created,
        gateway,
        gatewayTitle,
        id,
        kind,
        kindTitle,
        referenceId,
        status,
        statusTitle,
        stripeClientSecret,
        stripeIntentPaymentId,
        updated,
        user,
        verified,
      ];
}
