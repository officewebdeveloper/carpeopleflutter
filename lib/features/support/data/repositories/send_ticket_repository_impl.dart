import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/ticket.dart';
import '../../domain/repositories/send_ticket_repository.dart';
import '../datasources/send_ticket_remote_datasource.dart';

@LazySingleton(as: SendTicketRepository)
class SendTicketRepositoryImpl implements SendTicketRepository {
  final SendTicketRemoteDatasource? dataSource;

  SendTicketRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, Ticket>> sendTicket(
    String userId,
    String email,
    String subject,
    String message,
  ) async =>
      await http.repositoryHandler<Ticket>(
        result: () async => await dataSource!.sendTicket(
          userId,
          email,
          subject,
          message,
        ),
      );
}
