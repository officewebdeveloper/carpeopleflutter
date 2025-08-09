import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/cancel_swap_location_repository.dart';
import '../datasources/cancel_change_location_remote_datasource.dart';

@LazySingleton(as: CancelChangeLocationRepository)
class CancelChangeLocationRepositoryImpl
    implements CancelChangeLocationRepository {
  final CancelChangeLocationRemoteDatasource? datasource;

  CancelChangeLocationRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, String>> cancelChangeLocation(
    String? swapLocationId,
  ) async =>
      await http.repositoryHandler<String>(
        result: () async => await datasource!.cancelChangeLocation(
          swapLocationId,
        ),
      );
}
