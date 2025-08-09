import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/ticket_message.dart';
import '../repositories/answer_ticket_repository.dart';

@injectable
class PostAnswerTicketByParentTicketId {
  final AnswerTicketRepository? repository;

  PostAnswerTicketByParentTicketId(this.repository);

  Future<Either<Failure, TicketMessage>> answerTicket(
    String? parentTicketId,
    String message,
  ) async {
    return await repository!.answerTicket(parentTicketId, message);
  }
}
