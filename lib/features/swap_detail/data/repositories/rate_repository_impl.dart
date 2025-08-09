import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/rate_repository.dart';
import '../datasources/rate_remote_datasource.dart';

@LazySingleton(as: RateRepository)
class RateRepositoryImpl implements RateRepository {
  final RateRemoteDatasource? datasource;

  RateRepositoryImpl({
    required this.datasource,
  });
  @override
  Future<Either<Failure, String>> rate(
    String? receiverUserId,
    String? scorerUserId,
    String comment,
    int score,
    String? swapId,
  ) async =>
      await http.repositoryHandler<String>(
        result: () async => await datasource!.rate(
          receiverUserId,
          scorerUserId,
          comment,
          score,
          swapId,
        ),
      );
}
