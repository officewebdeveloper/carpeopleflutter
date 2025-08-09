import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class FirebaseUser extends Equatable {
  final String? userId;
  final String? userBackendId;
  final String? userName;
  final String? userProfileImage;
  final dynamic lastWriteTimestamp;
  final dynamic createdAt;
  final dynamic updatedAt;

  const FirebaseUser({
    this.userId,
    this.userBackendId,
    this.userName,
    this.userProfileImage,
    this.lastWriteTimestamp,
    this.createdAt,
    this.updatedAt,
  });

  FirebaseUser copyWith({
    String? userId,
    String? userBackendId,
    String? userName,
    String? userProfileImage,
    dynamic lastWriteTimestamp,
    dynamic createdAt,
    dynamic updatedAt,
  }) =>
      FirebaseUser(
        userId: userId ?? this.userId,
        userBackendId: userBackendId ?? this.userBackendId,
        userName: userName ?? this.userName,
        userProfileImage: userProfileImage ?? this.userProfileImage,
        lastWriteTimestamp: lastWriteTimestamp ?? this.lastWriteTimestamp,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  FirebaseUser.fromJson(Map<String, dynamic> json)
      : this(
          userId: json["UserId"] as String?,
          userBackendId: json["UserBackendId"] as String?,
          userName: json["UserName"] as String?,
          userProfileImage: json["UserProfileImage"] as String?,
          lastWriteTimestamp: json["LastWriteTimestamp"] as Timestamp?,
          createdAt: json["CreatedAt"] as Timestamp?,
          updatedAt: json["UpdatedAt"] as Timestamp?,
        );

  Map<String, Object?> toJson() => {
        "UserId": userId,
        "UserBackendId": userBackendId,
        "UserName": userName,
        "UserProfileImage": userProfileImage,
        "LastWriteTimestamp": lastWriteTimestamp,
        "CreatedAt": createdAt,
        "UpdatedAt": updatedAt,
      };

  @override
  List<Object?> get props => [
        userId,
        userBackendId,
        userName,
        userProfileImage,
        lastWriteTimestamp,
        createdAt,
        updatedAt,
      ];
}
