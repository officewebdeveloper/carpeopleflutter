import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../profile/domain/entities/user.dart';
import '../../domain/repositories/get_user_info_repository.dart';
import '../datasources/get_user_info_datasource.dart';

@LazySingleton(as: GetUserInfoRepository)
class GetUserInfoRepositoryImpl implements GetUserInfoRepository {
  final GetUserInfoRemoteDatasource? dataSource;

  GetUserInfoRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, User>> getUserInfoById(
    String? id,
  ) async =>
      await http.repositoryHandler<User>(
        result: () async => await dataSource!.getUserInfoById(id),
      );
}
