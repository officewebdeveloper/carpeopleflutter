import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/credit_card.dart';
import '../models/credit_card_model.dart';

abstract class GetCardsRemoteDatasource {
  /// Calls the baseUrl/creditCards/{userId} endpoint.
  ///
  /// Returns a list of [CreditCard] object on success
  /// Throws a [ServerException] for all error codes.
  Future<List<CreditCard>> getCards(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  );
}

@LazySingleton(as: GetCardsRemoteDatasource)
class GetCardsRemoteDatasourceImpl implements GetCardsRemoteDatasource {
  GetCardsRemoteDatasourceImpl();

  @override
  Future<List<CreditCardModel>> getCards(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async =>
      await http.getRequest<List<CreditCardModel>>(
        url: AppUrls.getCardsUrl(userId, direction, limit, sinceTimestamp),
        headers: await http.getHeaders(),
        onResult: (response) => creditCardListFromJson(
          utf8.decode(response.bodyBytes),
        ),
        onNoContentSuccess: () => [],
      );
}
