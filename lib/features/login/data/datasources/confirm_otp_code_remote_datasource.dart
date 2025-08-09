import 'dart:convert' as convert;

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/phone_confirm.dart';
import '../models/phone_confirm_model.dart';

abstract class ConfirmOtpCodeRemoteDatasoure {
  /// Calls the baseUrl/users/otpCode endpoint.
  ///
  /// Returns a confirm code on success
  /// Throws a [ServerException] for all error codes.
  Future<PhoneConfirm> postConfirmOtpCode(int otpCode, String? phoneNumber);
}

@LazySingleton(as: ConfirmOtpCodeRemoteDatasoure)
class ConfirmOtpCodeRemoteDatasoureImpl
    implements ConfirmOtpCodeRemoteDatasoure {
  ConfirmOtpCodeRemoteDatasoureImpl();

  @override
  Future<PhoneConfirmModel> postConfirmOtpCode(
    int otpCode,
    String? phoneNumber,
  ) async =>
      await http.postRequest<PhoneConfirmModel>(
        url: AppUrls.confirmOtpCodeUrl,
        headers: await http.getHeaders(putJsonHeader: true),
        body: '{"otpCode": $otpCode,"phoneNumber": "$phoneNumber"}',
        onResult: (response) {
          final extractedData =
              convert.json.decode(convert.utf8.decode(response.bodyBytes))
                  as Map<String, dynamic>?;
          if (extractedData == null) {
            return const PhoneConfirmModel();
          }
          final PhoneConfirmModel phoneConfirmModel =
              phoneConfirmModelFromJson(extractedData);

          return phoneConfirmModel;
        },
        onNotAcceptable: () {
          throw ServerException(
            'otpNotValid',
            AppUrls.confirmOtpCodeUrl,
          );
        },
      );
}
