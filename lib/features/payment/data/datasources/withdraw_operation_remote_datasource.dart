import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/withdraw.dart';
import '../models/withdraw_model.dart';

abstract class WithdrawOperationRemoteDatasource {
  Future<String> createWithdrawRequest(
    String userId,
    String creditCardId,
    int amount,
  );

  Future<String> deleteWithdrawRequest(String? withdrawId);

  Future<List<Withdraw>> getWithdrawRequests(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  );
}

@LazySingleton(as: WithdrawOperationRemoteDatasource)
class WithdrawOperationRemoteDatasourceImpl
    implements WithdrawOperationRemoteDatasource {
  @override
  Future<String> createWithdrawRequest(
    String userId,
    String creditCardId,
    int amount,
  ) async =>
      await http.postRequest<String>(
        url: AppUrls.createWithdrawUrl,
        body: json.encode({
          "amount": amount,
          "creditCardId": creditCardId,
          "userId": userId,
        }),
        headers: await http.getHeaders(putJsonHeader: true),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );

  @override
  Future<String> deleteWithdrawRequest(String? withdrawId) async =>
      await http.deleteRequest<String>(
        url: AppUrls.deleteWithdrawUrl(withdrawId!),
        headers: await http.getHeaders(),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );

  @override
  Future<List<WithdrawModel>> getWithdrawRequests(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) async =>
      await http.getRequest<List<WithdrawModel>>(
        url: AppUrls.withdrawsListUrl(userId, direction, sinceTimestamp, limit),
        headers: await http.getHeaders(),
        onResult: (response) => withdrawModelListFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
