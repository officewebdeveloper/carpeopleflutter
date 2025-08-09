import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http_ut;
import '../../../../core/util/token_handler.dart';
import '../../domain/entities/ticket.dart';
import '../models/ticket_model.dart';

abstract class SendTicketRemoteDatasource {
  /// Calls the baseUrl/tickets/create endpoint.
  ///
  /// Returns a [Ticket] object on success
  /// Throws a [ServerException] for all error codes.
  Future<Ticket> sendTicket(
    String userId,
    String email,
    String subject,
    String message,
  );
}

@LazySingleton(as: SendTicketRemoteDatasource)
class SendTicketRemoteDatasourceImpl implements SendTicketRemoteDatasource {
  SendTicketRemoteDatasourceImpl();

  @override
  Future<TicketModel> sendTicket(
    String userId,
    String email,
    String subject,
    String message,
  ) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse(
        AppUrls.createTicketUrl,
      ),
    );

    request.fields['userId'] = userId;
    request.fields['subject'] = subject;
    request.fields['message'] = message;
    request.headers['Content-Type'] = 'multipart/form-data';
    final token = await TokenHandler.getToken();
    request.headers['Authorization'] = 'Bearer $token';

    http.Response response =
        await http.Response.fromStream(await request.send());

    return http_ut.handleHttpResponse<TicketModel>(
      response: response,
      onResult: () => TicketModel.fromRawJson(
        utf8.decode(response.bodyBytes),
      ),
      onNoContentSuccess: () => const TicketModel(),
    );
  }
}
