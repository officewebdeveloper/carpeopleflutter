import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/car_ad.dart';
import '../models/car_ad_model.dart';

abstract class GetAdRemoteDatasource {
  /// Calls the baseUrl/ads/{trackId} endpoint.
  /// Retturns a [CarAd] object on success
  /// Throws a [ServerException] for all error codes.

  Future<CarAd> getCarAdByTrackId(
    String? trackId,
    String? myAdId,
    String userId,
  );
}

@LazySingleton(as: GetAdRemoteDatasource)
class GetAdRemoteDatasourceImpl implements GetAdRemoteDatasource {
  GetAdRemoteDatasourceImpl();

  @override
  Future<CarAdModel> getCarAdByTrackId(
    String? trackId,
    String? myAdId,
    String userId,
  ) async =>
      await http.getRequest<CarAdModel>(
        url: AppUrls.getAdUrl(myAdId, trackId, userId),
        headers: await http.getHeaders(),
        onResult: (response) => carAdModelFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
