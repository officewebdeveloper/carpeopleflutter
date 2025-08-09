import 'dart:convert';

import 'package:equatable/equatable.dart';

class HttpError extends Equatable {
  const HttpError({
    required this.status,
    required this.messages,
  });

  final int? status;
  final List<String>? messages;

  HttpError copyWith({
    int? status,
    List<String>? messages,
  }) =>
      HttpError(
        status: status ?? this.status,
        messages: messages ?? this.messages,
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "status": status,
        "messages": List<dynamic>.from(messages!.map((x) => x)),
      };

  @override
  List<Object?> get props => [
        status,
        messages,
      ];
}
