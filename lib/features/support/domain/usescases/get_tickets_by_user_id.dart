import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/ticket.dart';
import '../repositories/tickets_repostiroy.dart';

@injectable
class GetTicketsByUserId {
  final TicketsRepository? repository;

  GetTicketsByUserId(this.repository);

  Future<Either<Failure, List<Ticket>>> getTickets(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) async {
    return await repository!.getTickets(
      userId,
      direction,
      sinceTimestamp,
      limit,
    );
  }
}
