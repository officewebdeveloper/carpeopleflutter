import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class CancelSwapRequestRemoteDatasource {
  /// Calls the baseUrl/delete/{swapId} endpoint.
  /// Retturns a [String] object on success
  /// Throws a [ServerException] for all error codes.

  Future<String> cancelSwapRequest(String? swapId);
}

@LazySingleton(as: CancelSwapRequestRemoteDatasource)
class CancelSwapRequestRemoteDatasourceImpl
    implements CancelSwapRequestRemoteDatasource {
  CancelSwapRequestRemoteDatasourceImpl();

  @override
  Future<String> cancelSwapRequest(
    String? swapId,
  ) async =>
      await http.deleteRequest<String>(
        url: AppUrls.cancelSwapRequestUrl(swapId),
        headers: await http.getHeaders(),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
