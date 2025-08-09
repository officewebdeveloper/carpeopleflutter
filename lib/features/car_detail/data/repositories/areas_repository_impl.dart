import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../new_car/data/models/area_list.dart';
import '../../domain/repositories/areas_repository.dart';
import '../datasources/areas_remote_datasource.dart';

@LazySingleton(as: AreasRepository)
class AreasRepositoryImpl implements AreasRepository {
  final AreasRemoteDatasource? datasource;

  AreasRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, AreaList>> getAreas() async =>
      await http.repositoryHandler<AreaList>(
        result: () async => await datasource!.getAreas(),
      );
}
