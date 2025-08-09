import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../domain/entities/faq.dart';

List<FaqModel> faqModelFromJson(String str) =>
    List<FaqModel>.from(json.decode(str).map((x) => FaqModel.fromJson(x)));

String faqModelToJson(List<FaqModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FaqModel extends Faq {
  const FaqModel({
    String? id,
    DateTime? created,
    DateTime? updated,
    String? question,
    String? answer,
    num? arrange,
  }) : super(
          id: id,
          created: created,
          updated: updated,
          question: question,
          answer: answer,
          arrange: arrange,
        );

  factory FaqModel.fromJson(Map<String, dynamic> json) => FaqModel(
        id: json["id"],
        created: TimeUtil.parse(json["created"]),
        updated: TimeUtil.parse(json["updated"]),
        question: json["question"],
        answer: json["answer"],
        arrange: json["arrange"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "created": created!.toIso8601String(),
        "updated": updated!.toIso8601String(),
        "question": question,
        "answer": answer,
        "arrange": arrange,
      };
}
