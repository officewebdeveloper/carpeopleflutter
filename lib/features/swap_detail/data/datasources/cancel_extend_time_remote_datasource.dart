import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class CancelExtendTimeRemoteDatasource {
  Future<String> cancelExtendTime(
    String? extendTimeId,
  );
}

@LazySingleton(as: CancelExtendTimeRemoteDatasource)
class CancelExtendTimeRemoteDatasourceImpl
    implements CancelExtendTimeRemoteDatasource {
  CancelExtendTimeRemoteDatasourceImpl();
  @override
  Future<String> cancelExtendTime(
    String? extendTimeId,
  ) async =>
      await http.deleteRequest<String>(
        url: AppUrls.cancelExtendTimeUrl(extendTimeId!),
        headers: await http.getHeaders(),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
