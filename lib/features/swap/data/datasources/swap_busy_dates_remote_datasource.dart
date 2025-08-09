import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/swap_dates.dart';
import '../models/swap_dates_model.dart';

abstract class SwapBusyDatesRemoteDatasource {
  Future<SwapDates> getSwapBusyDates(
    String? senderAdId,
    String? receiverAdId,
  );
}

@LazySingleton(as: SwapBusyDatesRemoteDatasource)
class SwapBusyDatesRemoteDatasourceImpl
    implements SwapBusyDatesRemoteDatasource {
  @override
  Future<SwapDates> getSwapBusyDates(
    String? senderAdId,
    String? receiverAdId,
  ) async =>
      await http.getRequest<SwapDates>(
        url: AppUrls.swapBusyDatesUrl(senderAdId!, receiverAdId!),
        headers: await http.getHeaders(),
        onResult: (response) => SwapDatesModel.fromRawJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
