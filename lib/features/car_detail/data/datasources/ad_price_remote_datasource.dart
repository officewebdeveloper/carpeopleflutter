import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/ad_price.dart';
import '../models/ad_price_model.dart';

abstract class AdPriceRemoteDatasource {
  /// Calls the baseUrl/ads/{adId}/myads/{userId} endpoint.
  /// Retturns a list of [AdPrice] object on success
  /// Throws a [ServerException] for all error codes.
  Future<List<AdPrice>> getAdPrice(
    String? adId,
    String userId,
  );
}

@LazySingleton(as: AdPriceRemoteDatasource)
class AdPriceRemoteDatasourceImpl implements AdPriceRemoteDatasource {
  @override
  Future<List<AdPriceModel>> getAdPrice(
    String? adId,
    String userId,
  ) async =>
      await http.getRequest<List<AdPriceModel>>(
        url: AppUrls.getAdPricesUrl(adId!, userId),
        headers: await http.getHeaders(),
        onResult: (response) {
          return adPriceModelListFromJson(utf8.decode(response.bodyBytes));
        },
      );
}
