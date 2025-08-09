import 'dart:convert';

import 'package:equatable/equatable.dart';

class CarCondition extends Equatable {
  const CarCondition({
    required this.bodyAbout,
    required this.bodyCondition,
    required this.created,
    required this.id,
    required this.interiorAbout,
    required this.interiorCondition,
    required this.updated,
    required this.wheelsAbout,
    required this.wheelsCondition,
  });

  final String? bodyAbout;
  final String? bodyCondition;
  final DateTime? created;
  final String? id;
  final String? interiorAbout;
  final String? interiorCondition;
  final DateTime? updated;
  final String? wheelsAbout;
  final String? wheelsCondition;

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "bodyAbout": bodyAbout,
        "bodyCondition": bodyCondition,
        "created": created!.toIso8601String(),
        "id": id,
        "interiorAbout": interiorAbout,
        "interiorCondition": interiorCondition,
        "updated": updated!.toIso8601String(),
        "wheelsAbout": wheelsAbout,
        "wheelsCondition": wheelsCondition,
      };

  @override
  List<Object?> get props => [
        bodyAbout,
        bodyCondition,
        created,
        id,
        interiorAbout,
        interiorCondition,
        updated,
        wheelsAbout,
        wheelsCondition,
      ];
}
