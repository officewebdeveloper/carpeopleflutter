import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/step_check.dart';
import '../models/check_files_model.dart';

abstract class PostAvailabilityDatesRemoteDatasource {
  /// Calls the baseUrl/ads/availabilityDate/{trackId} endpoint.
  ///
  /// Returns a list of [StepCheck] object on success
  /// Throws a [ServerException] for all error codes.
  Future<StepCheck> sendAvailabilityDates(
    String trackId,
    Map<String, dynamic> data,
  );
}

@LazySingleton(as: PostAvailabilityDatesRemoteDatasource)
class PostAvailabilityDatesRemoteDatasourceImpl
    implements PostAvailabilityDatesRemoteDatasource {
  PostAvailabilityDatesRemoteDatasourceImpl();

  @override
  Future<StepCheckModel> sendAvailabilityDates(
    String trackId,
    Map<String, dynamic> data,
  ) async =>
      await http.postRequest<StepCheckModel>(
        url: AppUrls.sendAvailabilityDatesUrl(trackId),
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode(data),
        onResult: (response) => checkFilesModelFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
