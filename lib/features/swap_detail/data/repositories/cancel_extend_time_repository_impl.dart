import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/cancel_extend_time_repository.dart';
import '../datasources/cancel_extend_time_remote_datasource.dart';

@LazySingleton(as: CancelExtendTimeRepository)
class CancelExtendTimeRepositoryImpl implements CancelExtendTimeRepository {
  final CancelExtendTimeRemoteDatasource? datasource;

  CancelExtendTimeRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, String>> cancelExtendTimeRequest(
    String? extendTimeId,
  ) async =>
      http.repositoryHandler<String>(
        result: () async => await datasource!.cancelExtendTime(
          extendTimeId,
        ),
      );
}
