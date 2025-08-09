import 'dart:convert';

import '../../domain/entities/step_check.dart';

StepCheckModel checkFilesModelFromJson(String str) =>
    StepCheckModel.fromJson(json.decode(str));

String checkFilesModelToJson(StepCheckModel data) =>
    json.encode(data.toJson());

class StepCheckModel extends StepCheck {
  const StepCheckModel({
    num? lastCompleteStep,
    String? trackId,
  }) : super(
          lastCompleteStep: lastCompleteStep,
          trackId: trackId,
        );

  factory StepCheckModel.fromJson(Map<String, dynamic> json) =>
      StepCheckModel(
        lastCompleteStep: json["lastCompleteStep"],
        trackId: json["trackId"],
      );

  Map<String, dynamic> toJson() => {
        "lastCompleteStep": lastCompleteStep,
        "trackId": trackId,
      };
}
