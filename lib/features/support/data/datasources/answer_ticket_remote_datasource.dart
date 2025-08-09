import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http_ut;
import '../../../../core/util/token_handler.dart';
import '../../domain/entities/ticket.dart';
import '../../domain/entities/ticket_message.dart';
import '../models/ticket_message_model.dart';

abstract class AnswerTicketRemoteDatasource {
  /// Calls the baseUrl/tickets/create endpoint.
  ///
  /// Returns a [Ticket] object on success
  /// Throws a [ServerException] for all error codes.
  Future<TicketMessage> answerTicket(
    String? parentTicketId,
    String message,
  );
}

@LazySingleton(as: AnswerTicketRemoteDatasource)
class AnswerTicketRemoteDatasourceImpl implements AnswerTicketRemoteDatasource {
  AnswerTicketRemoteDatasourceImpl();

  @override
  Future<TicketMessageModel> answerTicket(
    String? parentTicketId,
    String message,
  ) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse(
        AppUrls.answerTicketUrl,
      ),
    );

    request.fields['parentTicketId'] = parentTicketId!;
    request.fields['message'] = message;
    request.headers['Content-Type'] = 'multipart/form-data';
    final token = await TokenHandler.getToken();
    request.headers['Authorization'] = "Bearer $token";

    http.Response response =
        await http.Response.fromStream(await request.send());

    return http_ut.handleHttpResponse<TicketMessageModel>(
      response: response,
      onResult: () => TicketMessageModel.fromRawJson(
        utf8.decode(response.bodyBytes),
      ),
      onNoContentSuccess: () => const TicketMessageModel(),
    );
  }
}
