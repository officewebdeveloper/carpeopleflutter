import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/ticket_message.dart';
import '../models/ticket_message_model.dart';

abstract class TicketMessagesRemoteDatasource {
  Future<List<TicketMessage>> getTicketMessages(
    String? ticketId,
    String direction,
    String? sinceTimestamp,
    int limit,
  );
}

@LazySingleton(as: TicketMessagesRemoteDatasource)
class TicketMessagesRemoteDatasourceImpl
    implements TicketMessagesRemoteDatasource {
  TicketMessagesRemoteDatasourceImpl();
  @override
  Future<List<TicketMessageModel>> getTicketMessages(
    String? ticketId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) async =>
      await http.getRequest<List<TicketMessageModel>>(
        url: AppUrls.getTicketMessagesUrl(
          ticketId ?? "",
          direction,
          sinceTimestamp,
          limit,
        ),
        headers: await http.getHeaders(),
        onResult: (response) => ticketMessageModelListFromJson(
          utf8.decode(response.bodyBytes),
        ),
        onNoContentSuccess: () => [],
      );
}
