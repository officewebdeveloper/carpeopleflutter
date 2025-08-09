import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/ticket.dart';

abstract class TicketsRepository {
  Future<Either<Failure, List<Ticket>>> getTickets(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  );
}
