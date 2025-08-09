import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../../swap/data/models/swap_request_model.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/entities/comment.dart';
import 'user_model.dart';

List<CommentModel> commentModelListFromJson(String str) =>
    List<CommentModel>.from(
        json.decode(str).map((x) => CommentModel.fromJson(x)));

class CommentModel extends Comment {
  CommentModel({
    String? comment,
    DateTime? created,
    String? id,
    UserModel? receiverUser,
    int? score,
    UserModel? senderUser,
    DateTime? updated,
    SwapRequest? swap,
  }) : super(
          comment: comment,
          created: created,
          id: id,
          receiverUser: receiverUser,
          score: score,
          senderUser: senderUser,
          updated: updated,
          swap: swap,
        );

  factory CommentModel.fromRawJson(String str) =>
      CommentModel.fromJson(json.decode(str));

  factory CommentModel.fromJson(Map<String, dynamic> json) => CommentModel(
        comment: json["comment"],
        created:
            TimeUtil.parse(json["created"] ?? DateTime.now().toIso8601String()),
        id: json["id"],
        receiverUser: json["receiverUser"] != null
            ? UserModel.fromJson(json["receiverUser"])
            : null,
        score: json["score"],
        senderUser: json["senderUser"] != null
            ? UserModel.fromJson(json["senderUser"])
            : null,
        updated:
            TimeUtil.parse(json["updated"] ?? DateTime.now().toIso8601String()),
        swap: json["swapRes"] != null
            ? SwapRequestModel.fromJson(json["swapRes"])
            : null,
      );
}
