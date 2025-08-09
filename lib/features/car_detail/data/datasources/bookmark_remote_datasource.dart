import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../home/data/models/car_ad_model.dart';
import '../../../home/domain/entities/car_ad.dart';

abstract class BookmarkRemoteDatasource {
  /// Calls the baseUrl/ads/bookmark/{adId}/{userId} endpoint.
  /// Retturns a [CarAd] object on success
  /// Throws a [ServerException] for all error codes.

  Future<CarAd> bookmarkAd(String? adId, String userId);
}

@LazySingleton(as: BookmarkRemoteDatasource)
class BookmarkRemoteDatasourceImpl implements BookmarkRemoteDatasource {
  BookmarkRemoteDatasourceImpl();

  @override
  Future<CarAdModel> bookmarkAd(
    String? adId,
    String userId,
  ) async =>
      await http.postRequest<CarAdModel>(
        url: AppUrls.bookmarkCarUrl(adId, userId),
        headers: await http.getHeaders(),
        onResult: (response) => carAdModelFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
