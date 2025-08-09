import 'package:equatable/equatable.dart';

class UserFcmTokens extends Equatable {
  final List<dynamic>? fcmTokens;

  const UserFcmTokens({
    this.fcmTokens,
  });

  UserFcmTokens copyWith({
    List<dynamic>? fcmTokens,
  }) =>
      UserFcmTokens(
        fcmTokens: fcmTokens ?? this.fcmTokens,
      );

  UserFcmTokens.fromJson(Map<String, dynamic> json)
      : this(
          fcmTokens: json["FcmTokens"] as List<dynamic>?,
        );

  Map<String, Object?> toJson() => {
        "FcmTokens": fcmTokens,
      };

  @override
  List<Object?> get props => [
        fcmTokens,
      ];
}
