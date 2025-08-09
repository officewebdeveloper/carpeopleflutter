import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class BlockModel extends Equatable {
  final String? blockerUserId;
  final String? blockedUserId;
  final dynamic createdAt;
  final dynamic updatedAt;

  const BlockModel({
    required this.blockerUserId,
    required this.blockedUserId,
    required this.createdAt,
    required this.updatedAt,
  });

  BlockModel.fromJson(Map<String, Object?> json)
      : this(
          blockerUserId: json["BlockerUserId"] as String?,
          blockedUserId: json["BlockedUserId"] as String?,
          createdAt: json["CreatedAt"] as Timestamp?,
          updatedAt: json["UpdatedAt"] as Timestamp?,
        );
  Map<String, Object?> toJson() {
    return {
      "BlockerUserId": blockerUserId,
      "BlockedUserId": blockedUserId,
      "CreatedAt": createdAt,
      "UpdatedAt": updatedAt,
    };
  }

  @override
  List<Object?> get props => [
        blockedUserId,
        createdAt,
      ];
}
