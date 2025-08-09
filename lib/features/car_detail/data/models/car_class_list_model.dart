import 'dart:convert';

import '../../../home/data/models/car_class_model.dart';
import '../../domain/entities/car_class_list.dart';

class CarClassListModel extends CarClassList {
  const CarClassListModel({
    List<CarClassModel>? content,
  }) : super(
          content: content,
        );

  factory CarClassListModel.fromRawJson(String str) =>
      CarClassListModel.fromJson(json.decode(str));

  factory CarClassListModel.fromJson(Map<String, dynamic> json) =>
      CarClassListModel(
        content: List<CarClassModel>.from(
            json["content"].map((x) => CarClassModel.fromJson(x))),
      );

  @override
  List<Object?> get props => [
        content,
      ];
}
