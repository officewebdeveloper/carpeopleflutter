import 'package:equatable/equatable.dart';

class User extends Equatable {
  final num? accountBalance;
  final String? accountBalanceFormatted;
  final String? bio;
  final DateTime? created;
  final String? email;
  final String? fullName;
  final String? id;
  final String? firebaseUID;
  final String? phoneNumber;
  final String? profileImageAddress;
  final num? status;
  final num? score;
  final num? postCount;
  final String? driverLicense;
  final num? driverLicenseStatus;
  final bool? callAllowed;
  final String? iAmOnSwappyFor;
  final num? age;
  final String? rule;
  final String? favoriteCars;
  final num? numberOfSwappedCars;
  final DateTime? updated;

  const User({
    required this.accountBalance,
    required this.accountBalanceFormatted,
    required this.bio,
    required this.created,
    required this.email,
    required this.fullName,
    required this.id,
    required this.firebaseUID,
    required this.phoneNumber,
    required this.profileImageAddress,
    required this.status,
    required this.score,
    required this.postCount,
    required this.driverLicense,
    required this.driverLicenseStatus,
    required this.callAllowed,
    required this.iAmOnSwappyFor,
    required this.age,
    required this.rule,
    required this.favoriteCars,
    required this.numberOfSwappedCars,
    required this.updated,
  });

  User copyWith({
    num? accountBalance,
    String? accountBalanceFormatted,
    num? age,
    String? bio,
    bool? callAllowed,
    DateTime? created,
    String? driverLicense,
    String? email,
    String? favoriteCars,
    String? fullName,
    String? id,
    String? firebaseUID,
    String? iAmOnSwappyFor,
    String? phoneNumber,
    String? profileImageAddress,
    String? rule,
    num? score,
    num? postCount,
    num? driverLicenseStatus,
    num? status,
    num? numberOfSwappedCars,
    DateTime? updated,
  }) =>
      User(
        accountBalance: accountBalance ?? this.accountBalance,
        accountBalanceFormatted:
            accountBalanceFormatted ?? this.accountBalanceFormatted,
        age: age ?? this.age,
        bio: bio ?? this.bio,
        callAllowed: callAllowed ?? this.callAllowed,
        created: created ?? this.created,
        driverLicense: driverLicense ?? this.driverLicense,
        driverLicenseStatus: driverLicenseStatus ?? this.driverLicenseStatus,
        email: email ?? this.email,
        favoriteCars: favoriteCars ?? this.favoriteCars,
        fullName: fullName ?? this.fullName,
        id: id ?? this.id,
        firebaseUID: firebaseUID ?? this.firebaseUID,
        iAmOnSwappyFor: iAmOnSwappyFor ?? this.iAmOnSwappyFor,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        profileImageAddress: profileImageAddress ?? this.profileImageAddress,
        rule: rule ?? this.rule,
        score: score ?? this.score,
        postCount: postCount ?? this.postCount,
        status: status ?? this.status,
        numberOfSwappedCars: numberOfSwappedCars ?? this.numberOfSwappedCars,
        updated: updated ?? this.updated,
      );

  @override
  List<Object?> get props => [
        accountBalance,
        accountBalanceFormatted,
        bio,
        created,
        email,
        fullName,
        id,
        phoneNumber,
        profileImageAddress,
        status,
        score,
        driverLicense,
        callAllowed,
        iAmOnSwappyFor,
        age,
        rule,
        favoriteCars,
        numberOfSwappedCars,
        updated,
      ];
}
