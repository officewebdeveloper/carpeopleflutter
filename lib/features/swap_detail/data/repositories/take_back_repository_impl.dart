import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/take_back_repository.dart';
import '../datasources/take_back_remote_datasource.dart';

@LazySingleton(as: TakeBackRepository)
class TakeBackRepositoryImpl implements TakeBackRepository {
  final TakeBackRemoteDatasource? datasource;

  TakeBackRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, String>> takeback(
    String? swapId,
    String? userId,
  ) async =>
      await http.repositoryHandler<String>(
        result: () async => await datasource!.createTakeBackRequest(
          swapId,
          userId,
        ),
      );
}
