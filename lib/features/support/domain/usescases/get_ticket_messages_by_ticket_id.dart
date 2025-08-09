import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/ticket_message.dart';
import '../repositories/ticket_messages_repository.dart';

@injectable
class GetTicketMessagesByTicketId {
  final TicketMessagesRepository? repository;

  GetTicketMessagesByTicketId(this.repository);

  Future<Either<Failure, List<TicketMessage>>> getTicketMessages(
    String? ticketId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) async {
    return await repository!.getTicketMessages(
      ticketId,
      direction,
      sinceTimestamp,
      limit,
    );
  }
}
