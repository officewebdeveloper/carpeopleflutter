import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class CancelChangeLocationRemoteDatasource {
  /// Calls the baseUrl/swapplocations/delete/{swapLocationId} endpoint.
  /// Retturns a [String] object on success
  /// Throws a [ServerException] for all error codes.
  Future<String> cancelChangeLocation(
    String? swapLocationId,
  );
}

@LazySingleton(as: CancelChangeLocationRemoteDatasource)
class CancelChangeLocationRemoteDatasourceImpl
    implements CancelChangeLocationRemoteDatasource {
  CancelChangeLocationRemoteDatasourceImpl();

  @override
  Future<String> cancelChangeLocation(
    String? swapLocationId,
  ) async =>
      await http.deleteRequest<String>(
        url: AppUrls.cancelChangeLocationUrl(swapLocationId),
        headers: await http.getHeaders(),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
