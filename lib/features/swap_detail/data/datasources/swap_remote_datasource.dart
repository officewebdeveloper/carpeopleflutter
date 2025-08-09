import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../swap/data/models/swap_request_model.dart';
import '../../../swap/domain/entities/swap_request.dart';

abstract class SwapRemoteDatasource {
  Future<SwapRequest> getSwap(String? swapId);
}

@LazySingleton(as: SwapRemoteDatasource)
class SwapRemoteDatasourceImpl implements SwapRemoteDatasource {
  SwapRemoteDatasourceImpl();
  @override
  Future<SwapRequestModel> getSwap(String? swapId) async =>
      await http.getRequest<SwapRequestModel>(
        url: AppUrls.getSwapUrl(swapId!),
        headers: await http.getHeaders(),
        onResult: (response) => SwapRequestModel.fromRawJson(
          utf8.decode(response.bodyBytes),
        ),
        onNoContentSuccess: () => const SwapRequestModel(),
      );
}
