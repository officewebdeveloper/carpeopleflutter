import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/step_check.dart';
import '../models/check_files_model.dart';

abstract class DeleteFileRemoteDatasource {
  /// Calls the baseUrl/ads/deleteFile/{userId} endpoint.
  ///
  /// Returns a list of [StepCheck] object on success
  /// Throws a [ServerException] for all error codes.
  Future<StepCheck> deleteFile(
    String? trackId,
    int kind,
  );
}

@LazySingleton(as: DeleteFileRemoteDatasource)
class DeleteFileRemoteDatasourceImpl implements DeleteFileRemoteDatasource {
  DeleteFileRemoteDatasourceImpl();

  @override
  Future<StepCheckModel> deleteFile(String? trackId, int kind) async =>
      await http.deleteRequest<StepCheckModel>(
        url: AppUrls.deleteFileUrl(trackId, kind),
        headers: await http.getHeaders(),
        onResult: (response) => checkFilesModelFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
