import 'dart:convert';

import '../../../profile/data/models/user_model.dart';
import '../../domain/entities/phone_confirm.dart';

PhoneConfirmModel phoneConfirmModelFromJson(Map<String, dynamic> json) =>
    PhoneConfirmModel.fromJson(json);

String phoneConfirmModelToJson(PhoneConfirmModel data) =>
    json.encode(data.toJson());

class PhoneConfirmModel extends PhoneConfirm {
  const PhoneConfirmModel({
    String? id,
    bool? signedUp,
    UserModel? user,
  }) : super(
          id: id,
          signedUp: signedUp,
          user: user,
        );

  factory PhoneConfirmModel.fromJson(Map<String, dynamic> json) =>
      PhoneConfirmModel(
        id: json["id"],
        signedUp: json["signedUp"],
        user: userModelFromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "signedUp": signedUp,
        "user": userModelToJson(user as UserModel),
      };
}
