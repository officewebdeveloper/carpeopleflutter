import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../domain/entities/user_rate.dart';

List<UserRateModel> userRateModelListFromJson(String str) =>
    List<UserRateModel>.from(
        json.decode(str).map((x) => UserRateModel.fromJson(x)));

class UserRateModel extends UserRate {
  UserRateModel({
    dynamic id,
    dynamic created,
    dynamic updated,
    num? score,
    ScorerUserModel? scorerUser,
  }) : super(
          created: created,
          id: id,
          score: score,
          scorerUser: scorerUser,
          updated: updated,
        );

  factory UserRateModel.fromRawJson(String str) =>
      UserRateModel.fromJson(json.decode(str));

  factory UserRateModel.fromJson(Map<String, dynamic> json) => UserRateModel(
        id: json["id"],
        created: json["created"],
        updated: json["updated"],
        score: json["score"],
        scorerUser: ScorerUserModel.fromJson(json["scorerUser"]),
      );
}

class ScorerUserModel extends ScorerUser {
  ScorerUserModel({
    String? id,
    DateTime? created,
    DateTime? updated,
    String? phoneNumber,
    dynamic email,
    String? fullName,
    dynamic bio,
    String? profileImageAddress,
    num? accountBalance,
    String? accountBalanceFormatted,
    num? roundedScore,
    num? status,
    List<dynamic>? userScores,
  }) : super(
          accountBalance: accountBalance,
          accountBalanceFormatted: accountBalanceFormatted,
          bio: bio,
          created: created,
          email: email,
          fullName: fullName,
          id: id,
          phoneNumber: phoneNumber,
          profileImageAddress: profileImageAddress,
          roundedScore: roundedScore,
          status: status,
          updated: updated,
          userScores: userScores,
        );

  factory ScorerUserModel.fromRawJson(String str) =>
      ScorerUserModel.fromJson(json.decode(str));

  factory ScorerUserModel.fromJson(Map<String, dynamic> json) =>
      ScorerUserModel(
        id: json["id"],
        created:
            TimeUtil.parse(json["created"] ?? DateTime.now().toIso8601String()),
        updated:
            TimeUtil.parse(json["updated"] ?? DateTime.now().toIso8601String()),
        phoneNumber: json["phoneNumber"],
        email: json["email"],
        fullName: json["fullName"],
        bio: json["bio"],
        profileImageAddress: json["profileImageAddress"],
        accountBalance: json["accountBalance"],
        accountBalanceFormatted: json["accountBalanceFormatted"],
        roundedScore: json["roundedScore"],
        status: json["status"],
        userScores: [""],
      );
}
