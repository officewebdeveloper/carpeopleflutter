import 'dart:convert' as convert;

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../profile/data/models/user_model.dart';
import '../../../profile/domain/entities/user.dart';

abstract class CompeleteUserSignupRemoteDatasoure {
  /// Calls the baseUrl/users/complete/{id} endpoint.
  ///
  /// Returns a user object on success
  /// Throws a [ServerException] for all error codes.
  Future<User> postCompleteUserSignup(
    String id,
    String fullName,
    String phoneNumber,
  );
}

@LazySingleton(as: CompeleteUserSignupRemoteDatasoure)
class CompeleteUserSignupRemoteDatasoureImpl
    implements CompeleteUserSignupRemoteDatasoure {
  CompeleteUserSignupRemoteDatasoureImpl();

  @override
  Future<UserModel> postCompleteUserSignup(
    String id,
    String fullName,
    String phoneNumber,
  ) async =>
      await http.postRequest<UserModel>(
        url: AppUrls.completeUserUrl(id),
        headers: await http.getHeaders(putJsonHeader: true),
        body: '{"fullName": "$fullName", "phoneNumber": "$phoneNumber"}',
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
