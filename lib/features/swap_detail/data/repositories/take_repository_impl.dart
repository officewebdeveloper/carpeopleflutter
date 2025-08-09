import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/take_repository.dart';
import '../datasources/take_remote_datasource.dart';

@LazySingleton(as: TakeRepository)
class TakeRepositoryImpl implements TakeRepository {
  final TakeRemoteDatasource? datasource;

  TakeRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, String>> take(
    String? swapId,
    String? userId,
  ) async =>
      await http.repositoryHandler<String>(
        result: () async => await datasource!.createTakeRequest(swapId, userId),
      );
}
