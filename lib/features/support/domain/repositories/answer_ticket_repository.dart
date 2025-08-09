import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/ticket_message.dart';

abstract class AnswerTicketRepository {
  Future<Either<Failure, TicketMessage>> answerTicket(
    String? parentTicketId,
    String message,
  );
}
