import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../profile/data/models/er_transaction_model.dart';
import '../../../profile/domain/entities/er_transaction.dart';

abstract class CreatePaymentRemoteDatasource {
  Future<ErTransaction> createPayment(
    String userId,
    String? swapId,
  );

  Future<ErTransaction> createExtendPayment(
    String userId,
    String? extendId,
  );
}

@LazySingleton(as: CreatePaymentRemoteDatasource)
class CreatePaymentRemoteDatasourceImpl
    implements CreatePaymentRemoteDatasource {
  CreatePaymentRemoteDatasourceImpl();

  @override
  Future<ErTransactionModel> createPayment(
    String userId,
    String? swapId,
  ) async =>
      await http.postRequest<ErTransactionModel>(
        url: AppUrls.createPaymentUrl,
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode({
          "userId": userId,
          "swapId": swapId,
        }),
        onResult: (response) => ErTransactionModel.fromRawJson(
          utf8.decode(response.bodyBytes),
        ),
        onNoContentSuccess: () => const ErTransactionModel(),
      );

  @override
  Future<ErTransactionModel> createExtendPayment(
          String userId, String? extendId) async =>
      await http.postRequest(
        url: AppUrls.createExtendPaymentUrl,
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode({
          "userId": userId,
          "extendTimeId": extendId,
        }),
        onResult: (response) => ErTransactionModel.fromRawJson(
          utf8.decode(response.bodyBytes),
        ),
        onNoContentSuccess: () => const ErTransactionModel(),
      );
}
