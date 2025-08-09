import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/confirm_extend_time_repository.dart';
import '../datasources/confirm_extend_time_remote_datasource.dart';

@LazySingleton(as: ConfirmExtendTimeRepository)
class ConfirmExtendTimeRepositoryImpl implements ConfirmExtendTimeRepository {
  final ConfirmExtendTimeRemoteDatasource? datasource;

  ConfirmExtendTimeRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, String>> confirmExtendTimeRequest(
    String? extendTimeId,
    String? swapId,
    bool confirmation,
  ) async =>
      await http.repositoryHandler<String>(
        result: () async => await datasource!.confirmExtendTime(
          extendTimeId,
          swapId,
          confirmation,
        ),
      );
}
