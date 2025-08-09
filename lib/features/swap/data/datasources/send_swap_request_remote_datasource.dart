import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/swap_request.dart';
import '../models/swap_request_model.dart';

abstract class SendSwapRequestRemoteDatasource {
  /// Calls the baseUrl/swapps/start/{userId} endpoint.
  /// Retturns a [SwapRequest] object on success
  /// Throws a [ServerException] for all error codes.

  Future<SwapRequest> sendSwapRequest(
    String userId,
    Map<String, dynamic> swapReqData,
  );
}

@LazySingleton(as: SendSwapRequestRemoteDatasource)
class SendSwapRequestRemoteDatasourceImpl
    implements SendSwapRequestRemoteDatasource {
  SendSwapRequestRemoteDatasourceImpl();

  @override
  Future<SwapRequestModel> sendSwapRequest(
    String userId,
    Map<String, dynamic> swapReqData,
  ) async =>
      await http.postRequest<SwapRequestModel>(
        url: AppUrls.sendSwapRequestUrl(userId),
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode(swapReqData),
        onResult: (response) => SwapRequestModel.fromJson(
          json.decode(utf8.decode(response.bodyBytes)),
        ),
      );
}
