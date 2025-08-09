import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/payment_repository.dart';
import '../datasources/payment_remote_datasource.dart';

@LazySingleton(as: PaymentRepository)
class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentRemoteDatasource? datasource;

  PaymentRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, String>> pay(
    String? swapId,
    String? transactionId,
    String userId,
  ) async =>
      await http.repositoryHandler<String>(
        result: () async => await datasource!.payment(
          swapId,
          transactionId,
          userId,
        ),
      );

  @override
  Future<Either<Failure, String>> extendPay(
    String userId,
    String? extendId,
    String? transactionId,
  ) async =>
      await http.repositoryHandler<String>(
        result: () async => await datasource!.extendPayment(
          userId,
          extendId,
          transactionId,
        ),
      );
}
