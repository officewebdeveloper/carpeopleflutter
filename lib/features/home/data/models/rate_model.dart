import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../../profile/data/models/user_rate_model.dart';
import '../../domain/entities/rate.dart';

List<RateModel> rateModelListFromJson(String str) =>
    List<RateModel>.from(json.decode(str).map((x) => RateModel.fromJson(x)));

class RateModel extends Rate {
  const RateModel({
    String? comment,
    num? score,
    ScorerUserModel? user,
    DateTime? created,
    DateTime? updated,
  }) : super(
          comment: comment,
          score: score,
          user: user,
          created: created,
          updated: updated,
        );

  factory RateModel.fromRawJson(String str) =>
      RateModel.fromJson(json.decode(str));

  factory RateModel.fromJson(Map<String, dynamic> json) => RateModel(
        comment: json["comment"],
        score: json["score"],
        user: ScorerUserModel.fromJson(json["user"]),
        created:
            TimeUtil.parse(json["created"] ?? DateTime.now().toIso8601String()),
        updated:
            TimeUtil.parse(json["updated"] ?? DateTime.now().toIso8601String()),
      );

  @override
  List<Object?> get props => [
        score,
        user,
      ];
}
