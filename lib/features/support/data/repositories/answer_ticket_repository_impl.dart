import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/ticket_message.dart';
import '../../domain/repositories/answer_ticket_repository.dart';
import '../datasources/answer_ticket_remote_datasource.dart';

@LazySingleton(as: AnswerTicketRepository)
class AnswerTicketRepositoryImpl implements AnswerTicketRepository {
  final AnswerTicketRemoteDatasource? dataSource;

  AnswerTicketRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, TicketMessage>> answerTicket(
    String? parentTicketId,
    String message,
  ) async =>
      await http.repositoryHandler<TicketMessage>(
        result: () async => await dataSource!.answerTicket(
          parentTicketId,
          message,
        ),
      );
}
