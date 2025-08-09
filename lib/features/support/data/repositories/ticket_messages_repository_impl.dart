import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/ticket_message.dart';
import '../../domain/repositories/ticket_messages_repository.dart';
import '../datasources/ticket_messages_remote_datasource.dart';

@LazySingleton(as: TicketMessagesRepository)
class TicketMessagesRepositoryImpl implements TicketMessagesRepository {
  final TicketMessagesRemoteDatasource? datasource;

  TicketMessagesRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, List<TicketMessage>>> getTicketMessages(
    String? ticketId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) async =>
      http.repositoryHandler<List<TicketMessage>>(
        result: () async => await datasource!.getTicketMessages(
          ticketId,
          direction,
          sinceTimestamp,
          limit,
        ),
      );
}
