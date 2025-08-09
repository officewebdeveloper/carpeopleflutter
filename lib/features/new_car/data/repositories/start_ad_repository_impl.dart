import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/start_ad.dart';
import '../../domain/repositories/start_ad_repository.dart';
import '../datasources/start_ad_remote_datasource.dart';

@LazySingleton(as: StartAdRepository)
class StartAdRepositoryImpl implements StartAdRepository {
  final StartAdRemoteDatasource? dataSource;

  StartAdRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, StartAd>> startAdByUid(String uid) async =>
      await http.repositoryHandler<StartAd>(
        result: () async => await dataSource!.startAnAd(uid),
      );
}
