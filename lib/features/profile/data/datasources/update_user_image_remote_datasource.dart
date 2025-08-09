import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
// ignore: depend_on_referenced_packages
import 'package:http_parser/http_parser.dart';
import 'package:injectable/injectable.dart';
import 'package:universal_io/io.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http_ut;
import '../../../../core/util/token_handler.dart';
import '../../../profile/data/models/user_model.dart';
import '../../../profile/domain/entities/user.dart';

typedef OnUploadProgressCallback = void Function(int sentBytes, int totalBytes);

abstract class UpdateUserImageRemoteDatasource {
  /// Calls the baseUrl/users/updateImage/{id} endpoint.
  ///
  /// Returns a [User] object on success
  /// Throws a [ServerException] for all error codes.
  Future<User> patchUpdateUserImage(
    String id,
    Uint8List? image,
    //OnUploadProgressCallback onUploadProgress,
  );

  Future<User> patchUpdateUserDriversLisence(
    String id,
    Uint8List? image,
  );
}

@LazySingleton(as: UpdateUserImageRemoteDatasource)
class UpdateUserImageRemoteDatasoureImpl
    implements UpdateUserImageRemoteDatasource {
  UpdateUserImageRemoteDatasoureImpl();

  @override
  Future<UserModel> patchUpdateUserImage(
    String id,
    Uint8List? image,
  ) async {
    final request = http.MultipartRequest(
        'POST', Uri.parse(AppUrls.updateUserImageUrl(id)));
    request.files.add(
      http.MultipartFile.fromBytes(
        "img",
        image!.toList(),
        contentType: MediaType('image', 'jpeg'),
        filename: 'profileimage.jpg',
      ),
    );
    request.headers['accept'] = '*/*';
    request.headers['Content-Type'] = 'multipart/form-data';
    final token = await TokenHandler.getToken();
    request.headers['Authorization'] = "Bearer $token";

    final response = await request.send();

    final resp = await http.Response.fromStream(response);

    return http_ut.handleHttpResponse(
      response: resp,
      onResult: () {
        final extractedData = json.decode(resp.body) as Map<String, dynamic>?;
        if (extractedData == null) {
          return const UserModel();
        }
        final UserModel userModel = userModelFromJson(extractedData);

        return userModel;
      },
    );
  }

  static Future<String> readResponseAsString(HttpClientResponse response) {
    var completer = Completer<String>();
    var contents = StringBuffer();
    response.transform(utf8.decoder).listen((String data) {
      contents.write(data);
    }, onDone: () => completer.complete(contents.toString()));
    return completer.future;
  }

  @override
  Future<User> patchUpdateUserDriversLisence(
      String id, Uint8List? image) async {
    final request = http.MultipartRequest(
        'POST', Uri.parse(AppUrls.uploadUserLicenseUrl(id)));
    request.files.add(
      http.MultipartFile.fromBytes(
        "img",
        image!.toList(),
        contentType: MediaType('image', 'jpeg'),
        filename: 'driverslicense.jpg',
      ),
    );
    request.headers['accept'] = '*/*';
    request.headers['Content-Type'] = 'multipart/form-data';
    final token = await TokenHandler.getToken();
    request.headers['Authorization'] = "Bearer $token";

    final response = await request.send();
    final resp = await http.Response.fromStream(response);

    return http_ut.handleHttpResponse(
      response: resp,
      onResult: () {
        final extractedData = json.decode(resp.body) as Map<String, dynamic>?;
        if (extractedData == null) {
          return const UserModel();
        }
        final UserModel userModel = userModelFromJson(extractedData);

        return userModel;
      },
    );
  }
}
