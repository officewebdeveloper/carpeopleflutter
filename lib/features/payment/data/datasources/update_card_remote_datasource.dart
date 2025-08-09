import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/credit_card.dart';
import '../models/credit_card_model.dart';

abstract class UpdateCardRemoteDatasource {
  /// Calls the baseUrl/creditCards/update/{userId}/{cardId} endpoint.
  ///
  /// Returns a [CreditCard] object on success
  /// Throws a [ServerException] for all error codes.
  Future<CreditCard> updateCard(
    String userId,
    String? cardId,
    Map<String, dynamic> requestData,
  );
}

@LazySingleton(as: UpdateCardRemoteDatasource)
class UpdateCardRemoteDatasourceImpl implements UpdateCardRemoteDatasource {
  UpdateCardRemoteDatasourceImpl();
  @override
  Future<CreditCardModel> updateCard(
    String userId,
    String? cardId,
    Map<String, dynamic> requestData,
  ) async =>
      await http.putRequest<CreditCardModel>(
        url: AppUrls.editCardUrl(userId, cardId!),
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode(requestData),
        onResult: (response) => CreditCardModel.fromRawJson(
          utf8.decode(response.bodyBytes),
        ),
        onNoContentSuccess: () => const CreditCardModel(),
      );
}
