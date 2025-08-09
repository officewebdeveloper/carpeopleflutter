import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/start_ad.dart';
import '../models/start_ad_model.dart';

abstract class StartAdRemoteDatasource {
  /// Calls the baseUrl/ads/start/{userId} endpoint.
  ///
  /// Returns a list of [StartAd] object on success
  /// Throws a [ServerException] for all error codes.
  Future<StartAd> startAnAd(String uid);
}

@LazySingleton(as: StartAdRemoteDatasource)
class StartAdRemoteDatasourceImpl implements StartAdRemoteDatasource {
  StartAdRemoteDatasourceImpl();

  @override
  Future<StartAdModel> startAnAd(String uid) async =>
      await http.getRequest<StartAdModel>(
        url: AppUrls.startCreatingAdUrl(uid),
        headers: await http.getHeaders(),
        onResult: (response) => startAdModelFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
