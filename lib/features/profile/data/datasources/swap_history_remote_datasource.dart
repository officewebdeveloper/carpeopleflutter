import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../swap/data/models/swap_request_model.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/entities/swap_history.dart';

abstract class SwapHistoryRemoteDatasource {
  /// Calls the baseUrl/swapps/swapHistory/{userId} endpoint.
  ///
  /// [needComment] variable is for retrieving swaps that
  /// are not commented by the user
  ///
  /// Returns a list of [SwapHistory] object on success
  /// Throws a [ServerException] for all error codes.
  Future<List<SwapRequest>> getSwapHistory(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
    bool? needComment,
  );
}

@LazySingleton(as: SwapHistoryRemoteDatasource)
class SwapHistoryRemoteDatasourceImpl implements SwapHistoryRemoteDatasource {
  SwapHistoryRemoteDatasourceImpl();
  @override
  Future<List<SwapRequestModel>> getSwapHistory(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
    bool? needComment,
  ) async =>
      await http.getRequest<List<SwapRequestModel>>(
        url: AppUrls.getSwapHistory(
          userId,
          direction,
          limit,
          sinceTimestamp,
          needComment,
        ),
        headers: await http.getHeaders(),
        onResult: (response) => swapRequestModelListFromJson(
          utf8.decode(response.bodyBytes),
        ),
        onNoContentSuccess: () => [],
      );
}
