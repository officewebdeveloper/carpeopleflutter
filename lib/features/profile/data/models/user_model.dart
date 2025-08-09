import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../domain/entities/user.dart';

UserModel userModelFromJson(Map<String, dynamic> json) =>
    UserModel.fromJson(json);

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel extends User {
  const UserModel({
    int? accountBalance,
    String? accountBalanceFormatted,
    String? bio,
    DateTime? created,
    String? email,
    String? fullName,
    String? id,
    String? firebaseUID,
    String? phoneNumber,
    String? profileImageAddress,
    int? status,
    num? score,
    num? postCount,
    String? driverLicense,
    num? driverLicenseStatus,
    bool? callAllowed,
    String? iAmOnSwappyFor,
    num? age,
    String? rule,
    String? favoriteCars,
    num? numberOfSwappedCars,
    DateTime? updated,
  }) : super(
          accountBalance: accountBalance,
          accountBalanceFormatted: accountBalanceFormatted,
          bio: bio,
          created: created,
          email: email,
          fullName: fullName,
          id: id,
          firebaseUID: firebaseUID,
          phoneNumber: phoneNumber,
          profileImageAddress: profileImageAddress,
          status: status,
          score: score,
          postCount: postCount,
          driverLicense: driverLicense,
          driverLicenseStatus: driverLicenseStatus,
          callAllowed: callAllowed,
          iAmOnSwappyFor: iAmOnSwappyFor,
          age: age,
          rule: rule,
          favoriteCars: favoriteCars,
          numberOfSwappedCars: numberOfSwappedCars,
          updated: updated,
        );

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        accountBalance: json["accountBalance"],
        accountBalanceFormatted: json["accountBalanceFormatted"],
        bio: json["bio"],
        created: json["created"] != null
            ? TimeUtil.parse(json["created"])
            : DateTime.now(),
        email: json["email"],
        fullName: json["fullName"],
        id: json["id"],
        firebaseUID: json["firebaseUid"],
        phoneNumber: json["phoneNumber"],
        profileImageAddress: json["profileImageAddress"],
        status: json["status"],
        score: json["score"],
        postCount: json["post_count"],
        driverLicense: json["driverLicense"],
        driverLicenseStatus: json["driverLicenseStatus"],
        callAllowed: json["callAllowed"] ?? true,
        iAmOnSwappyFor: json["imonswappyfor"],
        age: json["age"],
        rule: json["rule"],
        favoriteCars: json["favoriteCars"],
        numberOfSwappedCars: json["numberOfSwappedCars"],
        updated: json['updated'] != null
            ? TimeUtil.parse(json["updated"])
            : DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        "accountBalance": accountBalance,
        "accountBalanceFormatted": accountBalanceFormatted,
        "bio": bio,
        "created": created!.toIso8601String(),
        "email": email,
        "fullName": fullName,
        "id": id,
        "firebaseUid": firebaseUID,
        "phoneNumber": phoneNumber,
        "profileImageAddress": profileImageAddress,
        "status": status,
        "score": score,
        "post_count": postCount,
        "driverLicense": driverLicense,
        "driverLicenseStatus": driverLicenseStatus,
        "callAllowed": callAllowed,
        "imonswappyfor": iAmOnSwappyFor,
        "age": age,
        "rule": rule,
        "favoriteCars": favoriteCars,
        "numberOfSwappedCars": numberOfSwappedCars,
        "updated": updated!.toIso8601String(),
      };
}
