import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class ConfirmExtendTimeRemoteDatasource {
  Future<String> confirmExtendTime(
    String? extendTimeId,
    String? swapId,
    bool confirmation,
  );
}

@LazySingleton(as: ConfirmExtendTimeRemoteDatasource)
class ConfirmExtendTimeRemoteDatasourceImpl
    implements ConfirmExtendTimeRemoteDatasource {
  ConfirmExtendTimeRemoteDatasourceImpl();
  @override
  Future<String> confirmExtendTime(
    String? extendTimeId,
    String? swapId,
    bool confirmation,
  ) async =>
      await http.postRequest<String>(
        url: AppUrls.confirmExtendTimeUrl(extendTimeId!, swapId!),
        headers: await http.getHeaders(putJsonHeader: true),
        body: confirmation.toString(),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
