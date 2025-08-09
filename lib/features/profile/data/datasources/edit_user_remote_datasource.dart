import 'dart:convert' as convert;

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../profile/data/models/user_model.dart';
import '../../../profile/domain/entities/user.dart';

abstract class EditUserRemoteDatasoure {
  /// Calls the baseUrl/users/update/{id} endpoint.
  ///
  /// Returns a [User] object on success
  /// Throws a [ServerException] for all error codes.
  Future<User> putEditUserInfo(
    String id,
    String bio,
    String email,
    String fullName,
    String phoneNumber,
    bool callAllowed,
    String iAmOnSwappyFor,
    String favoriteCars,
  );

  Future<String> updateUserRules(String userId, String rules);
}

@LazySingleton(as: EditUserRemoteDatasoure)
class EditUserRemoteDatasoureImpl implements EditUserRemoteDatasoure {
  EditUserRemoteDatasoureImpl();

  @override
  Future<UserModel> putEditUserInfo(
    String id,
    String bio,
    String email,
    String fullName,
    String phoneNumber,
    bool callAllowed,
    String iAmOnSwappyFor,
    String favoriteCars,
  ) async =>
      await http.putRequest<UserModel>(
        url: AppUrls.editUserUrl(id),
        headers: await http.getHeaders(putJsonHeader: true),
        body: convert.json.encode({
          "bio": bio,
          "callAllowed": callAllowed,
          "email": email,
          "fullName": fullName,
          "phoneNumber": phoneNumber,
          "imonswappyfor": iAmOnSwappyFor,
          "favoriteCars": favoriteCars,
        }),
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

  @override
  Future<String> updateUserRules(String userId, String rules) async =>
      await http.postRequest<String>(
        url: AppUrls.updateUserRulesUrl(userId),
        headers: await http.getHeaders(putTextHeader: true),
        body: rules,
        onResult: (_) => 'OK',
      );
}
