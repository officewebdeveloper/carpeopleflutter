import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class ReportModel extends Equatable {
  final String? reportId;
  final String? chatRoomId;
  final String? reporteeId;
  final String? reporterId;
  final bool? isResolved;
  final dynamic createdAt;
  final dynamic updatedAt;

  const ReportModel({
    required this.reportId,
    required this.chatRoomId,
    required this.reporteeId,
    required this.reporterId,
    required this.isResolved,
    required this.createdAt,
    required this.updatedAt,
  });

  ReportModel.fromJson(Map<String, dynamic> json)
      : this(
          reportId: json["ReportId"] as String?,
          chatRoomId: json["ChatRoomId"] as String?,
          reporteeId: json["ReporteeId"] as String?,
          reporterId: json["ReporterId"] as String?,
          isResolved: json["IsResolved"] as bool?,
          createdAt: json["CreatedAt"] as Timestamp?,
          updatedAt: json["UpdatedAt"] as Timestamp?,
        );

  Map<String, Object?> toJson() {
    return {
      "ReportId": reportId,
      "ChatRoomId": chatRoomId,
      "ReporteeId": reporteeId,
      "ReporterId": reporterId,
      "IsResolved": isResolved,
      "CreatedAt": createdAt,
      "UpdatedAt": updatedAt,
    };
  }

  @override
  List<Object?> get props => [
        reportId,
        chatRoomId,
        reporteeId,
        reporterId,
        isResolved,
        createdAt,
        updatedAt,
      ];
}
