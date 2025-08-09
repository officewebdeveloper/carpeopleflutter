import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class PaymentRemoteDatasource {
  /// Calls the baseUrl/swapps/payment endpoint.
  ///
  /// Returns a [String] object on success
  /// Throws a [ServerException] for all error codes.
  Future<String> payment(
    String? swapId,
    String? transactionId,
    String userId,
  );

  Future<String> extendPayment(
    String userId,
    String? extendId,
    String? transactionId,
  );
}

@LazySingleton(as: PaymentRemoteDatasource)
class PaymentRemoteDatasourceImpl implements PaymentRemoteDatasource {
  PaymentRemoteDatasourceImpl();
  @override
  Future<String> payment(
    String? swapId,
    String? transactionId,
    String userId,
  ) async =>
      await http.postRequest<String>(
        url: AppUrls.swapPaymentUrl,
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode(
          {
            "swapId": swapId,
            "transactionId": transactionId,
            "userId": userId,
          },
        ),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );

  @override
  Future<String> extendPayment(
    String userId,
    String? extendId,
    String? transactionId,
  ) async =>
      await http.postRequest<String>(
        url: AppUrls.swapExtendPaymentUrl,
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode(
          {
            "userId": userId,
            "extendId": extendId,
            "transactionId": transactionId,
          },
        ),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
