import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/ticket.dart';
import '../models/ticket_model.dart';

abstract class TicketsRemoteDatasource {
  Future<List<Ticket>> getTickets(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  );
}

@LazySingleton(as: TicketsRemoteDatasource)
class TicketsRemoteDatasourceImpl implements TicketsRemoteDatasource {
  TicketsRemoteDatasourceImpl();
  @override
  Future<List<TicketModel>> getTickets(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) async =>
      await http.getRequest<List<TicketModel>>(
        url: AppUrls.getTicketsUrl(userId, direction, sinceTimestamp, limit),
        headers: await http.getHeaders(),
        onResult: (response) => ticketModelListFromJson(
          utf8.decode(response.bodyBytes),
        ),
        onNoContentSuccess: () => [],
      );
}
