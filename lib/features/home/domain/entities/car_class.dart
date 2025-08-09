import 'dart:convert';

import 'package:equatable/equatable.dart';

class CarClass extends Equatable {
  const CarClass({
    required this.className,
    required this.created,
    required this.highPrice,
    required this.id,
    required this.lowPrice,
    required this.updated,
  });

  final String? className;
  final DateTime? created;
  final int? highPrice;
  final String? id;
  final int? lowPrice;
  final DateTime? updated;

  CarClass copyWith({
    String? className,
    DateTime? created,
    int? highPrice,
    String? id,
    int? lowPrice,
    DateTime? updated,
  }) =>
      CarClass(
        className: className ?? this.className,
        created: created ?? this.created,
        highPrice: highPrice ?? this.highPrice,
        id: id ?? this.id,
        lowPrice: lowPrice ?? this.lowPrice,
        updated: updated ?? this.updated,
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "className": className,
        "created": created!.toIso8601String(),
        "highPrice": highPrice,
        "id": id,
        "lowPrice": lowPrice,
        "updated": updated!.toIso8601String(),
      };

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
