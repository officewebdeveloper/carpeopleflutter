import 'dart:convert' as convert;

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../profile/data/models/user_model.dart';
import '../../../profile/domain/entities/user.dart';

abstract class GetUserInfoRemoteDatasource {
  /// Calls the baseUrl/users/{id} endpoint.
  ///
  /// Returns a [User] object on success
  /// Throws a [ServerException] for all error codes.
  Future<User> getUserInfoById(
    String? id,
  );
}

@LazySingleton(as: GetUserInfoRemoteDatasource)
class GetUserInfoRemoteDatasourceImpl implements GetUserInfoRemoteDatasource {
  GetUserInfoRemoteDatasourceImpl();

  @override
  Future<UserModel> getUserInfoById(
    String? id,
  ) async =>
      await http.getRequest<UserModel>(
        url: AppUrls.getUserUrl(id),
        headers: await http.getHeaders(),
        onResult: (response) {
          final extractedData =
              convert.json.decode(convert.utf8.decode(response.bodyBytes))
                  as Map<String, dynamic>?;
          if (extractedData == null) {
            return const UserModel();
          }
          final UserModel userModel = userModelFromJson(extractedData);

          return userModel;
        },
      );
}
