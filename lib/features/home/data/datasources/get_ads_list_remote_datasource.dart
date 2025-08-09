import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/car_ad.dart';
import '../models/car_ad_model.dart';

abstract class GetAdsListRemoteDatasource {
  /// Calls the baseUrl/ads/output/filter/{userId} endpoint.
  /// Retturns a list of [CarAd] object on success
  /// Throws a [ServerException] for all error codes.

  Future<List<CarAd>> getAdsList(
    String userId,
    Map<String, dynamic> filterData,
    String carId,
    int sort,
    String direction,
    String? sortId,
    int limit,
  );
}

@LazySingleton(as: GetAdsListRemoteDatasource)
class GetAdsListRemoteDatasourceImpl implements GetAdsListRemoteDatasource {
  GetAdsListRemoteDatasourceImpl();

  @override
  Future<List<CarAdModel>> getAdsList(
    String userId,
    Map<String, dynamic> filterData,
    String carId,
    int sort,
    String direction,
    String? sortId,
    int limit,
  ) async {
    String adId = carId.isNotEmpty ? "&adId=$carId" : "";

    return await http.postRequest<List<CarAdModel>>(
      url: AppUrls.homeAdsUrl(
        userId,
        sort,
        adId,
        direction,
        sortId,
        limit,
      ),
      headers: await http.getHeaders(putJsonHeader: true),
      body: json.encode(filterData),
      onResult: (response) {
        var list = carAdModelListFromJson(
          utf8.decode(response.bodyBytes),
        );

        return list;
      },
      onNotFound: () => [],
    );
  }
}
