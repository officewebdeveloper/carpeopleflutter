import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/ticket.dart';

abstract class SendTicketRepository {
  Future<Either<Failure, Ticket>> sendTicket(
    String userId,
    String email,
    String subject,
    String message,
  );
}
