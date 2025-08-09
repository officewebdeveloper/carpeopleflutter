import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class SeenNotificationRemoteDatasource {
  Future<String> setSeenNotification(String? notificationId);
}

@LazySingleton(as: SeenNotificationRemoteDatasource)
class SeenNotificationRemoteDatasourceImpl
    implements SeenNotificationRemoteDatasource {
  @override
  Future<String> setSeenNotification(String? notificationId) async =>
      await http.postRequest<String>(
        url: AppUrls.seenNotificationsUrl(notificationId!),
        headers: await http.getHeaders(),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
