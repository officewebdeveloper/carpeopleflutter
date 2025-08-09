import 'dart:convert';

import 'package:equatable/equatable.dart';

import '../../../home/domain/entities/car_class.dart';

class CarClassList extends Equatable {
  const CarClassList({
    required this.content,
  });

  final List<CarClass>? content;

  CarClassList copyWith({
    List<CarClass>? content,
  }) =>
      CarClassList(
        content: content ?? this.content,
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "content": List<dynamic>.from(content!.map((x) => x.toJson())),
      };

  @override
  List<Object?> get props => [
        content,
      ];
}
