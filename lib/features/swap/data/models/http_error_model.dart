import 'dart:convert';

import '../../domain/entities/http_error.dart';

class HttpErrorModel extends HttpError {
  const HttpErrorModel({
    int? status,
    List<String>? messages,
  }) : super(
          status: status,
          messages: messages,
        );

  factory HttpErrorModel.fromRawJson(String str) =>
      HttpErrorModel.fromJson(json.decode(str));

  factory HttpErrorModel.fromJson(Map<String, dynamic> json) => HttpErrorModel(
        status: json["status"],
        messages: List<String>.from(json["messages"].map((x) => x)),
      );

  @override
  List<Object?> get props => [
        status,
        messages,
      ];
}
