import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/step_check.dart';
import '../models/check_files_model.dart';

abstract class PostCarDetailsRemoteDatasource {
  /// Calls the baseUrl/ads/carDetails/{tracId} endpoint.
  ///
  /// Returns a list of [StepCheck] object on success
  /// Throws a [ServerException] for all error codes.
  Future<StepCheck> sendCarDetails(
    String trackId,
    Map<String, dynamic> carDetails,
  );
}

@LazySingleton(as: PostCarDetailsRemoteDatasource)
class PostCarDetailsRemoteDatasourceImpl
    implements PostCarDetailsRemoteDatasource {
  PostCarDetailsRemoteDatasourceImpl();

  @override
  Future<StepCheckModel> sendCarDetails(
    String trackId,
    Map<String, dynamic> carDetails,
  ) async {
    // Map<String, dynamic> carDetails = {
    //   "brand": brand,
    //   "color": color,
    //   "cylinders": cylinders,
    //   "fuel": fuel,
    //   "kilometer": kilometer,
    //   "model": model,
    //   "seats": seats,
    //   "type": type,
    //   "year": year,
    // };
    return await http.postRequest<StepCheckModel>(
      url: AppUrls.sendCarDetailsUrl(trackId),
      headers: await http.getHeaders(putJsonHeader: true),
      body: json.encode(carDetails),
      onResult: (response) => checkFilesModelFromJson(
        utf8.decode(response.bodyBytes),
      ),
    );
  }
}
