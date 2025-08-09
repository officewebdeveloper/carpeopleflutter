import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/delete_ad_repository.dart';
import '../datasources/delete_ad_remote_datasource.dart';

@LazySingleton(as: DeleteAdRepository)
class DeleteAdRepositoryImpl implements DeleteAdRepository {
  final DeleteAdRemoteDatasource? dataSource;

  DeleteAdRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, String>> deleteAd(String? adId) async =>
      await http.repositoryHandler(
        result: () async => await dataSource!.deleteAd(adId),
      );

  @override
  Future<Either<Failure, String>> hibernateAd(
    String? adId,
    bool type,
  ) async =>
      await http.repositoryHandler<String>(
        result: () async => await dataSource!.hibernateAd(
          adId,
          type,
        ),
      );
}
