import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/withdraw.dart';
import '../../domain/repositories/withdraw_operation_repository.dart';
import '../datasources/withdraw_operation_remote_datasource.dart';

@LazySingleton(as: WithdrawOperationRepository)
class WithdrawOperationRepositoryImpl implements WithdrawOperationRepository {
  final WithdrawOperationRemoteDatasource? datasource;

  WithdrawOperationRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, String>> createWithdrawRequest(
    String userId,
    String creditCardId,
    int amount,
  ) async =>
      http.repositoryHandler<String>(
        result: () async => await datasource!.createWithdrawRequest(
          userId,
          creditCardId,
          amount,
        ),
      );

  @override
  Future<Either<Failure, String>> deleteWithdraw(String? withdrawId) async =>
      http.repositoryHandler<String>(
        result: () async => await datasource!.deleteWithdrawRequest(withdrawId),
      );

  @override
  Future<Either<Failure, List<Withdraw>>> getWithdraws(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) async =>
      await http.repositoryHandler<List<Withdraw>>(
        result: () async => await datasource!.getWithdrawRequests(
          userId,
          direction,
          sinceTimestamp,
          limit,
        ),
      );
}
