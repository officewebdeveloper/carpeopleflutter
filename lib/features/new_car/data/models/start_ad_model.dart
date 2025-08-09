import 'dart:convert';

import '../../domain/entities/start_ad.dart';

StartAdModel startAdModelFromJson(String str) =>
    StartAdModel.fromJson(json.decode(str));

String startAdModelToJson(StartAdModel data) => json.encode(data.toJson());

class StartAdModel extends StartAd {
  const StartAdModel({
    bool? isNew,
    String? trackId,
  }) : super(
          isNew: isNew,
          trackId: trackId,
        );

  factory StartAdModel.fromJson(Map<String, dynamic> json) => StartAdModel(
        isNew: json["_new"],
        trackId: json["trackId"],
      );

  Map<String, dynamic> toJson() => {
        "_new": isNew,
        "trackId": trackId,
      };
}
