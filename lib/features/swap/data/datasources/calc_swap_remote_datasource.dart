import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/calc_swap.dart';
import '../models/calc_swap_model.dart';

abstract class CalcSwapRemoteDatasource {
  /// Calls the baseUrl/swapps/pre/{receiverAdId}/{senderAdId} endpoint.
  /// Retturns a [SwapRequest] object on success
  /// Throws a [ServerException] for all error codes.
  Future<CalcSwap> calculateSwap(
    String? senderAdId,
    String? receiverAdId,
    String from,
    String to,
  );
}

@LazySingleton(as: CalcSwapRemoteDatasource)
class CalcSwapRemoteDatasourceImpl implements CalcSwapRemoteDatasource {
  CalcSwapRemoteDatasourceImpl();

  @override
  Future<CalcSwapModel> calculateSwap(
    String? senderAdId,
    String? receiverAdId,
    String from,
    String to,
  ) async =>
      await http.postRequest<CalcSwapModel>(
        url: AppUrls.calculateSwapUrl(senderAdId!, receiverAdId!),
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode(
          {
            "senderSwapAdReq": senderAdId,
            "receiverSwapAdReq": receiverAdId,
            "fromToDate": {
              "from": from,
              "to": to,
            }
          },
        ),
        onResult: (response) => CalcSwapModel.fromRawJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
