import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class DeleteCardRemoteDatasource {
  /// Calls the baseUrl/creditCards/{cardId} endpoint.
  ///
  /// Returns a [String] object on success
  /// Throws a [ServerException] for all error codes.
  Future<String> deleteCard(
    String? cardId,
  );
}

@LazySingleton(as: DeleteCardRemoteDatasource)
class DeleteCardRemoteDatasourceImpl implements DeleteCardRemoteDatasource {
  DeleteCardRemoteDatasourceImpl();
  @override
  Future<String> deleteCard(
    String? cardId,
  ) async =>
      await http.deleteRequest<String>(
        url: AppUrls.deleteCardUrl(cardId!),
        headers: await http.getHeaders(),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
