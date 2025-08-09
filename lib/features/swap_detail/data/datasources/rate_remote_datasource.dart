import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;

abstract class RateRemoteDatasource {
  Future<String> rate(
    String? adId,
    String? scorerUserId,
    String comment,
    int adScore,
    String? swapId,
  );
}

@LazySingleton(as: RateRemoteDatasource)
class RateRemoteDatasourceImpl implements RateRemoteDatasource {
  @override
  Future<String> rate(
    String? receiverUserId,
    String? scorerUserId,
    String comment,
    int score,
    String? swapId,
  ) async =>
      await http.postRequest<String>(
        url: AppUrls.rateAdUrl(),
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode(
          {
            "comment": comment,
            "receiverUser": receiverUserId,
            "score": score,
            "senderUser": scorerUserId,
            "swapId": swapId,
          },
        ),
        onResult: (_) => 'OK',
        onNoContentSuccess: () => 'OK',
      );
}
