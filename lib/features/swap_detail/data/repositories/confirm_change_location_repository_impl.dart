import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/confirm_change_location_repository.dart';
import '../datasources/confirm_change_location_datasource.dart';

@LazySingleton(as: ConfirmChangeLocationRepository)
class ConfirmChangeLocationRepositoryImpl
    implements ConfirmChangeLocationRepository {
  final ConfirmChangeLocationRemoteDatasource? datasource;

  ConfirmChangeLocationRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, String>> confirmChangeLocation(
    bool confirmation,
    String? swapLocationId,
  ) async =>
      await http.repositoryHandler(
        result: () async =>
            await datasource!.createConfirmChangeLocationRequest(
          confirmation,
          swapLocationId,
        ),
      );
}
