import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../domain/entities/area.dart';

List<AreaModel> areaModelFromJson(String str) =>
    List<AreaModel>.from(json.decode(str).map((x) => AreaModel.fromJson(x)));

String areaModelToJson(List<AreaModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AreaModel extends Area {
  const AreaModel({
    String? id,
    DateTime? created,
    DateTime? updated,
    String? content,
  }) : super(
          id: id,
          created: created,
          updated: updated,
          content: content,
        );

  factory AreaModel.fromJson(Map<String, dynamic> json) => AreaModel(
        id: json["id"],
        created: TimeUtil.parse(json["created"]),
        updated: TimeUtil.parse(json["updated"]),
        content: json["content"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "created": created!.toIso8601String(),
        "updated": updated!.toIso8601String(),
        "content": content,
      };
}
