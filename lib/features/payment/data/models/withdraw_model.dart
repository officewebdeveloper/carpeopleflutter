import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../../profile/data/models/user_model.dart';
import '../../domain/entities/withdraw.dart';
import 'credit_card_model.dart';

List<WithdrawModel> withdrawModelListFromJson(String str) =>
    List<WithdrawModel>.from(
        json.decode(str).map((x) => WithdrawModel.fromJson(x)));

class WithdrawModel extends Withdraw {
  const WithdrawModel({
    int? amount,
    DateTime? created,
    CreditCardModel? creditCard,
    String? id,
    int? status,
    String? statusTitle,
    DateTime? updated,
    UserModel? user,
  }) : super(
          amount: amount,
          created: created,
          creditCard: creditCard,
          id: id,
          status: status,
          statusTitle: statusTitle,
          updated: updated,
          user: user,
        );

  factory WithdrawModel.fromRawJson(String str) =>
      WithdrawModel.fromJson(json.decode(str));

  factory WithdrawModel.fromJson(Map<String, dynamic> json) => WithdrawModel(
        amount: json["amount"],
        created: TimeUtil.parse(json["created"]),
        creditCard: CreditCardModel.fromJson(json["creditCard"]),
        id: json["id"],
        status: json["status"],
        statusTitle: json["statusTitle"],
        updated: TimeUtil.parse(json["updated"]),
        user: UserModel.fromJson(json["user"]),
      );

  @override
  List<Object?> get props => [
        amount,
        created,
        creditCard,
        id,
        status,
        statusTitle,
        updated,
        user,
      ];
}
