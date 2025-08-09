import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class ExtendTimeRemoteDatasource {
  /// Calls the baseUrl/swapps/extendTimeRequest/{userId}/ endpoint.
  /// Retturns a [String] object on success
  /// Throws a [ServerException] for all error codes.
  Future<String> extendTime(
    String? userId,
    Map<String, dynamic> requestData,
  );
}

@LazySingleton(as: ExtendTimeRemoteDatasource)
class ExtendTimeRemoteDatasourceImpl implements ExtendTimeRemoteDatasource {
  @override
  Future<String> extendTime(
    String? userId,
    Map<String, dynamic> requestData,
  ) async =>
      await http.postRequest<String>(
        url: AppUrls.sendExtendTimeRequestUrl(userId!),
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode(requestData),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
