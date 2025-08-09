import 'dart:convert';

import '../../../new_car/data/models/area_list.dart';
import '../../../new_car/data/models/area_model.dart';

class AreaListModel extends AreaList {
  const AreaListModel({
    List<AreaModel>? content,
  }) : super(
          content: content,
        );

  factory AreaListModel.fromRawJson(String str) =>
      AreaListModel.fromJson(json.decode(str));

  factory AreaListModel.fromJson(Map<String, dynamic> json) => AreaListModel(
        content: List<AreaModel>.from(
            json["content"].map((x) => AreaModel.fromJson(x))),
      );

  @override
  List<Object?> get props => [
        content,
      ];
}
