import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../profile/domain/entities/er_transaction.dart';
import '../../domain/repositories/create_payment_repository.dart';
import '../datasources/create_payment_remote_datasource.dart';

@LazySingleton(as: CreatePaymentRepository)
class CreatePaymentRepositoryImpl implements CreatePaymentRepository {
  final CreatePaymentRemoteDatasource? datasource;

  CreatePaymentRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, ErTransaction>> createPayment(
    String userId,
    String? swapId,
  ) async =>
      await http.repositoryHandler<ErTransaction>(
        result: () async => await datasource!.createPayment(
          userId,
          swapId,
        ),
      );

  @override
  Future<Either<Failure, ErTransaction>> createExtendPayment(
    String userId,
    String? extendId,
  ) async =>
      await http.repositoryHandler<ErTransaction>(
        result: () async =>
            await datasource!.createExtendPayment(userId, extendId),
      );
}
