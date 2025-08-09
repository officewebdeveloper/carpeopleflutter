import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/app_notification.dart';
import '../models/app_notification_model.dart';

abstract class NotificationsRemoteDatasource {
  Future<List<AppNotification>> getNotifications(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  );
}

@LazySingleton(as: NotificationsRemoteDatasource)
class NotificationsRemoteDatasourceImpl
    implements NotificationsRemoteDatasource {
  @override
  Future<List<AppNotificationModel>> getNotifications(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) async =>
      await http.getRequest<List<AppNotificationModel>>(
        url: AppUrls.getNotificationsUrl(
          userId,
          direction,
          sinceTimestamp,
          limit,
        ),
        headers: await http.getHeaders(),
        onResult: (response) => notificationModelListFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
