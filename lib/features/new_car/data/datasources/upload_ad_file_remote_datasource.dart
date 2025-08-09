import 'dart:typed_data';

import 'package:http/http.dart' as http;
// ignore: depend_on_referenced_packages
import 'package:http_parser/http_parser.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http_ut;
import '../../../../core/util/token_handler.dart';
import '../../domain/entities/upload_ad_file.dart';
import '../models/upload_ad_file_model.dart';

abstract class UploadAdFileRemoteDatasource {
  /// Calls the baseUrl/ads/uploadFile/{trackId} endpoint.
  ///
  /// Returns a list of [UploadAdFile] object on success
  /// Throws a [ServerException] for all error codes.
  Future<UploadAdFile> uploadAdFile(
    String trackId,
    Uint8List? file,
    int kind,
  );
}

@LazySingleton(as: UploadAdFileRemoteDatasource)
class UploadAdFileRemoteDatasourceImpl implements UploadAdFileRemoteDatasource {
  UploadAdFileRemoteDatasourceImpl();

  @override
  Future<UploadAdFileModel> uploadAdFile(
    String trackId,
    Uint8List? file,
    int kind,
  ) async {
    if (file != null) {
      if (kind != 15) {
        final request = http.MultipartRequest(
            'POST', Uri.parse(AppUrls.uploadFileUrl(trackId)));
        request.files.add(
          http.MultipartFile.fromBytes(
            "file",
            file.toList(),
            contentType: MediaType('image', 'jpeg'),
            filename: 'profileimage.jpg',
          ),
        );
        request.fields['kind'] = "$kind";
        request.headers['accept'] = '*/*';
        request.headers['Content-Type'] = 'multipart/form-data';
        final token = await TokenHandler.getToken();
        request.headers['Authorization'] = "Bearer $token";

        final response = await request.send();

        final resp = await http.Response.fromStream(response);

        return http_ut.handleHttpResponse<UploadAdFileModel>(
          response: resp,
          onResult: () => uploadAdFileModelFromJson(resp.body),
        );
      } else {
        final request = http.MultipartRequest(
            'POST', Uri.parse(AppUrls.uploadFileUrl(trackId)));
        request.files.add(
          http.MultipartFile.fromBytes(
            "file",
            file.toList(),
            contentType: MediaType('video', 'mp4'),
            filename: 'carvideo.mp4',
          ),
        );
        request.fields['kind'] = "$kind";
        request.headers['accept'] = '*/*';
        request.headers['Content-Type'] = 'multipart/form-data';
        final token = await TokenHandler.getToken();
        request.headers['Authorization'] = "Bearer $token";

        final response = await request.send();

        final resp = await http.Response.fromStream(response);

        return http_ut.handleHttpResponse<UploadAdFileModel>(
          response: resp,
          onResult: () => uploadAdFileModelFromJson(resp.body),
        );
      }
    } else {
      throw Exception("Failed to load file");
    }
  }
}
