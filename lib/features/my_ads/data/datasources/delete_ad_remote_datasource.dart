import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class DeleteAdRemoteDatasource {
  /// Calls the baseUrl/ads/{adId} endpoint.
  /// Retturns a [String] object on success
  /// Throws a [ServerException] for all error codes.

  Future<String> deleteAd(String? adId);

  Future<String> hibernateAd(String? adId, bool type);
}

@LazySingleton(as: DeleteAdRemoteDatasource)
class DeleteAdRemoteDatasourceImpl implements DeleteAdRemoteDatasource {
  DeleteAdRemoteDatasourceImpl();

  @override
  Future<String> deleteAd(String? adId) async =>
      await http.deleteRequest<String>(
        url: AppUrls.deleteAdUrl(adId),
        headers: await http.getHeaders(),
        onResult: (_) => 'Ad deleted',
        onNoContentSuccess: () => 'Ad Deleted',
      );

  @override
  Future<String> hibernateAd(String? adId, bool type) async =>
      await http.putRequest<String>(
        url: AppUrls.hibernateAdUrl(adId, type),
        headers: await http.getHeaders(),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
