import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class SendSmsCodeRemoteDatasoure {
  /// Calls the baseUrl/users/smsCode endpoint.
  ///
  /// Returns a string on success
  /// Throws a [ServerException] for all error codes.
  Future<String> postSendSmsCode(String? phoneNumber);
}

@LazySingleton(as: SendSmsCodeRemoteDatasoure)
class SendSmsCodeRemoteDatasoureImpl implements SendSmsCodeRemoteDatasoure {
  SendSmsCodeRemoteDatasoureImpl();

  @override
  Future<String> postSendSmsCode(String? phoneNumber) async =>
      await http.postRequest<String>(
        url: AppUrls.sendSmsCodeUrl,
        headers: await http.getHeaders(putJsonHeader: true),
        body: '{"phoneNumber": "$phoneNumber"}',
        onResult: (response) => response.body,
        onNotAcceptable: () {
          throw ServerException(
            "limitReached",
            AppUrls.sendSmsCodeUrl,
          );
        },
      );
}
