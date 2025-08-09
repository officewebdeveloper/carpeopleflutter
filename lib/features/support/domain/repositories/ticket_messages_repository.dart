import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/ticket_message.dart';

abstract class TicketMessagesRepository {
  Future<Either<Failure, List<TicketMessage>>> getTicketMessages(
    String? ticketId,
    String direction,
    String? sinceTimestamp,
    int limit,
  );
}
