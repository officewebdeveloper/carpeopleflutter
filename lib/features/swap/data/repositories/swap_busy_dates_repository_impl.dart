import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/swap_dates.dart';
import '../../domain/repositories/swap_busy_dates_repository.dart';
import '../datasources/swap_busy_dates_remote_datasource.dart';

@LazySingleton(as: SwapBusyDatesRepository)
class SwapBusyDatesRepositoryImpl implements SwapBusyDatesRepository {
  final SwapBusyDatesRemoteDatasource? datasource;

  SwapBusyDatesRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, SwapDates>> getSwapBusyDates(
    String? senderAdId,
    String? receiverAdId,
  ) async =>
      await http.repositoryHandler<SwapDates>(
        result: () async => await datasource!.getSwapBusyDates(
          senderAdId,
          receiverAdId,
        ),
      );
}
