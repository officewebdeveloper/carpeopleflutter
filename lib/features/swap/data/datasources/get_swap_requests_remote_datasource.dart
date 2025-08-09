import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/swap_request.dart';
import '../models/swap_request_model.dart';

abstract class GetSwapRequestsRemoteDatasource {
  /// Calls the baseUrl/swapps/allRequest/{userId} endpoint.
  /// Retturns a list of [SwapRequest] object on success
  /// Throws a [ServerException] for all error codes.

  Future<List<SwapRequest>> getSwapRequests(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  );
}

@LazySingleton(as: GetSwapRequestsRemoteDatasource)
class GetSwapRequestsRemoteDatasourceImpl
    implements GetSwapRequestsRemoteDatasource {
  GetSwapRequestsRemoteDatasourceImpl();

  @override
  Future<List<SwapRequestModel>> getSwapRequests(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async =>
      await http.getRequest<List<SwapRequestModel>>(
        url: AppUrls.getSwapRequestsUrl(
          userId,
          direction,
          limit,
          sinceTimestamp,
        ),
        headers: await http.getHeaders(),
        onResult: (response) => swapRequestModelListFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
