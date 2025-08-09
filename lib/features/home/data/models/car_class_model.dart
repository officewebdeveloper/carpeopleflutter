import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../domain/entities/car_class.dart';

class CarClassModel extends CarClass {
  const CarClassModel({
    String? className,
    DateTime? created,
    int? highPrice,
    String? id,
    int? lowPrice,
    DateTime? updated,
  }) : super(
          className: className,
          created: created,
          highPrice: highPrice,
          id: id,
          lowPrice: lowPrice,
          updated: updated,
        );

  factory CarClassModel.fromRawJson(String str) =>
      CarClassModel.fromJson(json.decode(str));

  factory CarClassModel.fromJson(Map<String, dynamic> json) => CarClassModel(
        className: json["className"],
        created:
            TimeUtil.parse(json["created"] ?? DateTime.now().toIso8601String()),
        highPrice: json["highPrice"],
        id: json["id"],
        lowPrice: json["lowPrice"],
        updated:
            TimeUtil.parse(json["updated"] ?? DateTime.now().toIso8601String()),
      );

  @override
  List<Object?> get props => [
        className,
        created,
        highPrice,
        id,
        lowPrice,
        updated,
      ];
}
