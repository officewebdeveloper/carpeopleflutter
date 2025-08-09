import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/step_check.dart';
import '../models/check_files_model.dart';

abstract class CheckFilesRemoteDatasource {
  /// Calls the baseUrl/ads/checkFiles/{userId} endpoint.
  ///
  /// Returns a list of [StepCheck] object on success
  /// Throws a [ServerException] for all error codes.
  Future<StepCheck> checkFiles(String trackId);
}

@LazySingleton(as: CheckFilesRemoteDatasource)
class CheckFilesRemoteDatasourceImpl implements CheckFilesRemoteDatasource {
  CheckFilesRemoteDatasourceImpl();

  @override
  Future<StepCheckModel> checkFiles(String trackId) async =>
      await http.getRequest<StepCheckModel>(
        url: AppUrls.checkFilesUrl(trackId),
        headers: await http.getHeaders(),
        onResult: (response) => checkFilesModelFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
