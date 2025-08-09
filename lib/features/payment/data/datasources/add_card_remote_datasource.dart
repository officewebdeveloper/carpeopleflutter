import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/credit_card.dart';
import '../models/credit_card_model.dart';

abstract class AddCardRemoteDatasource {
  /// Calls the baseUrl/creditCards/save/{id} endpoint.
  ///
  /// Returns a [CreditCard] object on success
  /// Throws a [ServerException] for all error codes.
  Future<CreditCard> addCard(
    String userId,
    Map<String, dynamic> requestData,
  );
}

@LazySingleton(as: AddCardRemoteDatasource)
class AddCardRemoteDatasourceImpl implements AddCardRemoteDatasource {
  AddCardRemoteDatasourceImpl();
  @override
  Future<CreditCardModel> addCard(
    String userId,
    Map<String, dynamic> requestData,
  ) async {
    requestData.putIfAbsent("cvc", () => "314");
    return await http.postRequest<CreditCardModel>(
      url: AppUrls.addCardUrl(userId),
      headers: await http.getHeaders(putJsonHeader: true),
      body: json.encode(requestData),
      onResult: (response) => CreditCardModel.fromRawJson(
        utf8.decode(response.bodyBytes),
      ),
      onNoContentSuccess: () => const CreditCardModel(),
    );
  }
}
