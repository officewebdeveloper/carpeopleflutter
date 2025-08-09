import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../home/data/models/car_ad_model.dart';
import '../../../home/domain/entities/car_ad.dart';

abstract class MyAdsListRemoteDatasource {
  /// Calls the baseUrl/ads/{userId} endpoint.
  /// Retturns a list of [CarAd] object on success
  /// Throws a [ServerException] for all error codes.

  Future<List<CarAd>> getMyAdsList(String? userId);
}

@LazySingleton(as: MyAdsListRemoteDatasource)
class MyAdsListRemoteDatasourceImpl implements MyAdsListRemoteDatasource {
  MyAdsListRemoteDatasourceImpl();

  @override
  Future<List<CarAdModel>> getMyAdsList(String? userId) async =>
      await http.getRequest<List<CarAdModel>>(
        url: AppUrls.myAdsListUrl(userId),
        headers: await http.getHeaders(),
        onResult: (response) => carAdModelListFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
