import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/ticket.dart';
import '../../domain/repositories/tickets_repostiroy.dart';
import '../datasources/tickets_remote_datasource.dart';

@LazySingleton(as: TicketsRepository)
class TicketsRepositoryImpl implements TicketsRepository {
  final TicketsRemoteDatasource? datasource;

  TicketsRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, List<Ticket>>> getTickets(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) async =>
      await http.repositoryHandler<List<Ticket>>(
        result: () async => await datasource!.getTickets(
          userId,
          direction,
          sinceTimestamp,
          limit,
        ),
      );
}
