import 'package:equatable/equatable.dart';

import 'user.dart';

class ErTransaction extends Equatable {
  const ErTransaction({
    required this.amount,
    required this.amountFormatted,
    required this.created,
    required this.gateway,
    required this.gatewayTitle,
    required this.id,
    required this.kind,
    required this.kindTitle,
    required this.referenceId,
    required this.status,
    required this.statusTitle,
    required this.stripeClientSecret,
    required this.stripeIntentPaymentId,
    required this.updated,
    required this.user,
    required this.verified,
  });

  final num? amount;
  final String? amountFormatted;
  final DateTime? created;
  final int? gateway;
  final String? gatewayTitle;
  final String? id;
  final int? kind;
  final String? kindTitle;
  final String? referenceId;
  final int? status;
  final String? statusTitle;
  final String? stripeClientSecret;
  final String? stripeIntentPaymentId;
  final DateTime? updated;
  final User? user;
  final bool? verified;

  ErTransaction copyWith({
    int? amount,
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
    User? user,
    bool? verified,
  }) =>
      ErTransaction(
        amount: amount ?? this.amount,
        amountFormatted: amountFormatted ?? this.amountFormatted,
        created: created ?? this.created,
        gateway: gateway ?? this.gateway,
        gatewayTitle: gatewayTitle ?? this.gatewayTitle,
        id: id ?? this.id,
        kind: kind ?? this.kind,
        kindTitle: kindTitle ?? this.kindTitle,
        referenceId: referenceId ?? this.referenceId,
        status: status ?? this.status,
        statusTitle: statusTitle ?? this.statusTitle,
        stripeClientSecret: stripeClientSecret ?? this.stripeClientSecret,
        stripeIntentPaymentId:
            stripeIntentPaymentId ?? this.stripeIntentPaymentId,
        updated: updated ?? this.updated,
        user: user ?? this.user,
        verified: verified ?? this.verified,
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
