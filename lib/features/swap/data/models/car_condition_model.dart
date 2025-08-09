import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../domain/entities/car_condition.dart';

class CarConditionModel extends CarCondition {
  const CarConditionModel({
    String? bodyAbout,
    String? bodyCondition,
    DateTime? created,
    String? id,
    String? interiorAbout,
    String? interiorCondition,
    DateTime? updated,
    String? wheelsAbout,
    String? wheelsCondition,
  }) : super(
          bodyAbout: bodyAbout,
          bodyCondition: bodyCondition,
          created: created,
          id: id,
          interiorAbout: interiorAbout,
          interiorCondition: interiorCondition,
          updated: updated,
          wheelsAbout: wheelsAbout,
          wheelsCondition: wheelsCondition,
        );

  factory CarConditionModel.fromRawJson(String str) =>
      CarConditionModel.fromJson(json.decode(str));

  factory CarConditionModel.fromJson(Map<String, dynamic> json) =>
      CarConditionModel(
        bodyAbout: json["bodyAbout"],
        bodyCondition: json["bodyCondition"],
        created:
            TimeUtil.parse(json["created"] ?? DateTime.now().toIso8601String()),
        id: json["id"],
        interiorAbout: json["interiorAbout"],
        interiorCondition: json["interiorCondition"],
        updated:
            TimeUtil.parse(json["updated"] ?? DateTime.now().toIso8601String()),
        wheelsAbout: json["wheelsAbout"],
        wheelsCondition: json["wheelsCondition"],
      );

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
