import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/extend_time_repository.dart';
import '../datasources/extend_time_remote_datasource.dart';

@LazySingleton(as: ExtendTimeRepository)
class ExtendTimeRepositoryImpl implements ExtendTimeRepository {
  final ExtendTimeRemoteDatasource? datasource;

  ExtendTimeRepositoryImpl({
    required this.datasource,
  });
  @override
  Future<Either<Failure, String>> sendExtendTimeRequest(
    String? userId,
    Map<String, dynamic> requestData,
  ) async =>
      await http.repositoryHandler<String>(
        result: () async => await datasource!.extendTime(userId, requestData),
      );
}
