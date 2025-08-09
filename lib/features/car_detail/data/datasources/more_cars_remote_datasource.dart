import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../home/data/models/car_ad_model.dart';
import '../../../home/domain/entities/car_ad.dart';

abstract class MoreCarsRemoteDatasource {
  /// Calls the baseUrl/swapps/extraSorts/{userId}/{adId} endpoint.
  /// Retturns a list of [CarAd] object on success
  /// Throws a [ServerException] for all error codes.
  Future<List<CarAd>> getMoreCars(
    String userId,
    String? adId,
    int type,
  );
}

@LazySingleton(as: MoreCarsRemoteDatasource)
class MoreCarsRemoteDatasourceImpl implements MoreCarsRemoteDatasource {
  @override
  Future<List<CarAdModel>> getMoreCars(
    String userId,
    String? adId,
    int type,
  ) async =>
      await http.getRequest<List<CarAdModel>>(
        url: AppUrls.getMoreCarsUrl(userId, adId!, type),
        headers: await http.getHeaders(),
        onResult: (response) => carAdModelListFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
