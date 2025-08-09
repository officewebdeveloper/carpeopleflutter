import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/ticket.dart';
import '../repositories/send_ticket_repository.dart';

@injectable
class PostSendTicket {
  final SendTicketRepository? repository;
  PostSendTicket(this.repository);

  Future<Either<Failure, Ticket>> getData(
    String userId,
    String email,
    String subject,
    String message,
  ) async {
    return await repository!.sendTicket(
      userId,
      email,
      subject,
      message,
    );
  }
}
