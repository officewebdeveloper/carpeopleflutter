import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../domain/entities/car_brand.dart';

List<CarBrandModel> carBrandModelFromJson(String str) =>
    List<CarBrandModel>.from(
        json.decode(str).map((x) => CarBrandModel.fromJson(x)));

String carBrandModelToJson(List<CarBrandModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CarBrandModel extends CarBrand {
  const CarBrandModel({
    String? id,
    DateTime? created,
    DateTime? updated,
    bool? verified,
    String? name,
  }) : super(
          id: id,
          created: created,
          updated: updated,
          verified: verified,
          name: name,
        );

  factory CarBrandModel.fromJson(Map<String, dynamic> json) => CarBrandModel(
        id: json["id"],
        created: TimeUtil.parse(json["created"]),
        updated: TimeUtil.parse(json["updated"]),
        verified: json["verified"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "created": created!.toIso8601String(),
        "updated": updated!.toIso8601String(),
        "verified": verified,
        "name": name,
      };
}
