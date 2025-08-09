import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class ConfirmChangeLocationRemoteDatasource {
  /// Calls the baseUrl/swapplocations/confirmation endpoint.
  /// Retturns a [String] object on success
  /// Throws a [ServerException] for all error codes.
  Future<String> createConfirmChangeLocationRequest(
    bool confirmation,
    String? swapLocationId,
  );
}

@LazySingleton(as: ConfirmChangeLocationRemoteDatasource)
class ConfirmChangeLocationRemoteDatasourceImpl
    implements ConfirmChangeLocationRemoteDatasource {
  ConfirmChangeLocationRemoteDatasourceImpl();

  @override
  Future<String> createConfirmChangeLocationRequest(
    bool confirmation,
    String? swapLocationId,
  ) async =>
      await http.postRequest<String>(
        url: AppUrls.confirmChangeLocationRequest(confirmation, swapLocationId),
        headers: await http.getHeaders(),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
