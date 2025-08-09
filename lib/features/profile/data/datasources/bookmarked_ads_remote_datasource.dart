import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../home/data/models/car_ad_model.dart';
import '../../../home/domain/entities/car_ad.dart';

abstract class BookmarkedAdsRemoteDatasource {
  /// Calls the baseUrl/bookmark/{userId} endpoint.
  /// Retturns a list of [CarAd] object on success
  /// Throws a [ServerException] for all error codes.

  Future<List<CarAd>> getBookmarkedAds(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  );
}

@LazySingleton(as: BookmarkedAdsRemoteDatasource)
class BookmarkedAdsRemoteDatasourceImpl
    implements BookmarkedAdsRemoteDatasource {
  BookmarkedAdsRemoteDatasourceImpl();

  @override
  Future<List<CarAdModel>> getBookmarkedAds(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async =>
      await http.getRequest<List<CarAdModel>>(
        url: AppUrls.getBookmarkedAdsUrl(
          userId,
          direction,
          limit,
          sinceTimestamp,
        ),
        headers: await http.getHeaders(),
        onResult: (response) => carAdModelListFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
