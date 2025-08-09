import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class FcmTokenRemoteDatasource {
  Future<String> updateFcmToken(String userId, String? fcmToken);
}

@LazySingleton(as: FcmTokenRemoteDatasource)
class FcmTokenRemoteDatasourceImpl implements FcmTokenRemoteDatasource {
  @override
  Future<String> updateFcmToken(String userId, String? fcmToken) async =>
      await http.patchRequest<String>(
        url: AppUrls.updateFcmTokenUrl(userId),
        headers: await http.getHeaders(),
        body: fcmToken,
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
