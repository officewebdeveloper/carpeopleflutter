import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/seen_notification_repository.dart';
import '../datasources/seen_notification_remote_datasource.dart';

@LazySingleton(as: SeenNotificationRepository)
class SeenNotificationRepositoryImpl implements SeenNotificationRepository {
  final SeenNotificationRemoteDatasource? datasource;

  SeenNotificationRepositoryImpl({
    required this.datasource,
  });
  @override
  Future<Either<Failure, String>> setSeenNotification(
          String? notificationId) async =>
      await http.repositoryHandler<String>(
        result: () async =>
            await datasource!.setSeenNotification(notificationId),
      );
}
