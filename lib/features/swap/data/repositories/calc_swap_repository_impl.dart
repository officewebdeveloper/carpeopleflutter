import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/calc_swap.dart';
import '../../domain/repositories/calc_swap_repository.dart';
import '../datasources/calc_swap_remote_datasource.dart';

@LazySingleton(as: CalcSwapRepository)
class CalcSwapRepositoryImpl implements CalcSwapRepository {
  final CalcSwapRemoteDatasource? datasource;

  CalcSwapRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, CalcSwap>> calculateSwap(
    String? senderAdId,
    String? receiverAdId,
    String from,
    String to,
  ) async =>
      await http.repositoryHandler<CalcSwap>(
        result: () async => await datasource!.calculateSwap(
          senderAdId,
          receiverAdId,
          from,
          to,
        ),
      );
}
