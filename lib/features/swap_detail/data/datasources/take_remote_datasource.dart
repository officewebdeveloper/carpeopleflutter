import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class TakeRemoteDatasource {
  /// Calls the baseUrl/swapps/take endpoint.
  /// Retturns a [String] object on success
  /// Throws a [ServerException] for all error codes.
  Future<String> createTakeRequest(
    String? swapId,
    String? userId,
  );
}

@LazySingleton(as: TakeRemoteDatasource)
class TakeRemoteDatasourceImpl implements TakeRemoteDatasource {
  TakeRemoteDatasourceImpl();

  @override
  Future<String> createTakeRequest(
    String? swapId,
    String? userId,
  ) async =>
      await http.postRequest(
        url: AppUrls.swapTakeUrl,
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode(
          {
            "swapId": swapId,
            "userId": userId,
          },
        ),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
