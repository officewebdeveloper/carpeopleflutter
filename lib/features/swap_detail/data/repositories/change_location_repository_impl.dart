import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/change_location_repository.dart';
import '../datasources/change_location_remote_datasource.dart';

@LazySingleton(as: ChangeLocationRepository)
class ChangeLocationRepositoryImpl implements ChangeLocationRepository {
  final ChangeLocationRemoteDatasource? datasource;

  ChangeLocationRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, String>> createChangeLocationRequest(
    String? userId,
    Map<String, dynamic> requestData,
  ) async =>
      await http.repositoryHandler<String>(
        result: () async => await datasource!.createChangeLocationRequest(
          userId,
          requestData,
        ),
      );
}
