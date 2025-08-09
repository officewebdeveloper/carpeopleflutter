import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/step_check.dart';
import '../models/check_files_model.dart';

abstract class PostAboutCarRemoteDatasource {
  /// Calls the baseUrl/ads/aboutCar/{trackId} endpoint.
  ///
  /// Returns a list of [StepCheck] object on success
  /// Throws a [ServerException] for all error codes.
  Future<StepCheck> sendAboutCar(
    String trackId,
    String extraDetails,
  );
}

@LazySingleton(as: PostAboutCarRemoteDatasource)
class PostAboutCarRemoteDatasourceImpl implements PostAboutCarRemoteDatasource {
  PostAboutCarRemoteDatasourceImpl();

  @override
  Future<StepCheckModel> sendAboutCar(
    String trackId,
    String extraDetails,
  ) async =>
      await http.postRequest<StepCheckModel>(
        url: AppUrls.sendAboutCarUrl(trackId),
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode({"details": extraDetails}),
        onResult: (response) => checkFilesModelFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
