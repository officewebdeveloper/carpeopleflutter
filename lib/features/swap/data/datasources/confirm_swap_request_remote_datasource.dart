import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/swap_request.dart';
import '../models/swap_request_model.dart';

abstract class ConfirmSwapRequestRemoteDatasource {
  /// Calls the baseUrl/confirmation/{swapId}?isAccepted={bool} endpoint.
  /// Retturns a [SwapRequest] object on success
  /// Throws a [ServerException] for all error codes.

  Future<SwapRequest> confirmSwapRequest(
    String? swapId,
    bool isAccpeted,
  );
}

@LazySingleton(as: ConfirmSwapRequestRemoteDatasource)
class ConfirmSwapRequestRemoteDatasourceImpl
    implements ConfirmSwapRequestRemoteDatasource {
  ConfirmSwapRequestRemoteDatasourceImpl();

  @override
  Future<SwapRequestModel> confirmSwapRequest(
    String? swapId,
    bool isAccepted,
  ) async =>
      await http.postRequest<SwapRequestModel>(
        url: AppUrls.confirmSwapRequestUrl(swapId, isAccepted),
        headers: await http.getHeaders(),
        onResult: (_) => const SwapRequestModel(),
        onNoContentSuccess: () => const SwapRequestModel(),
      );
}
