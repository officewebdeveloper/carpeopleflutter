import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/car_ad.dart';
import '../models/car_ad_model.dart';

abstract class SearchAdsRemoteDatasource {
  /// Calls the baseUrl/ads/output/search/{userId} endpoint.
  /// Retturns a list of [CarAd] object on success
  /// Throws a [ServerException] for all error codes.

  Future<List<CarAd>> searchAds(
    String userId,
    String query,
    String adId,
    String direction,
    int limit,
    String? sinceTimestamp,
  );
}

@LazySingleton(as: SearchAdsRemoteDatasource)
class SearchAdsRemoteDatasourceImpl implements SearchAdsRemoteDatasource {
  SearchAdsRemoteDatasourceImpl();

  @override
  Future<List<CarAdModel>> searchAds(
    String userId,
    String query,
    String adId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async =>
      await http.postRequest<List<CarAdModel>>(
        url: AppUrls.searchAdsUrl(direction, limit, sinceTimestamp),
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode({
          "searchText": query,
          "userId": userId,
          "adId": adId.isNotEmpty ? adId : null,
        }),
        onResult: (response) => carAdModelListFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
