import 'dart:convert';

import '../../domain/entities/upload_ad_file.dart';

UploadAdFileModel uploadAdFileModelFromJson(String str) =>
    UploadAdFileModel.fromJson(json.decode(str));

String uploadAdFileModelToJson(UploadAdFileModel data) =>
    json.encode(data.toJson());

class UploadAdFileModel extends UploadAdFile {
  const UploadAdFileModel({
    String? id,
    String? link,
    String? trackId,
  }) : super(
          id: id,
          link: link,
          trackId: trackId,
        );

  factory UploadAdFileModel.fromJson(Map<String, dynamic> json) =>
      UploadAdFileModel(
        id: json["id"],
        link: json["link"],
        trackId: json["trackId"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "link": link,
        "trackId": trackId,
      };
}
