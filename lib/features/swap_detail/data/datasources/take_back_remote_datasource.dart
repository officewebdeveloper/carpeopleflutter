import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class TakeBackRemoteDatasource {
  /// Calls the baseUrl/swapps/takeBack endpoint.
  /// Retturns a [String] object on success
  /// Throws a [ServerException] for all error codes.
  Future<String> createTakeBackRequest(
    String? swapId,
    String? userId,
  );
}

@LazySingleton(as: TakeBackRemoteDatasource)
class TakeBackRemoteDatasourceImpl implements TakeBackRemoteDatasource {
  TakeBackRemoteDatasourceImpl();

  @override
  Future<String> createTakeBackRequest(
    String? swapId,
    String? userId,
  ) async =>
      await http.postRequest<String>(
        url: AppUrls.swapTakeBackUrl,
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode({
          "swapId": swapId,
          "userId": userId,
        }),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
