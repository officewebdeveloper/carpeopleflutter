import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/car_brand.dart';
import '../../domain/repositories/car_brand_repository.dart';
import '../datasources/car_brands_remote_datasource.dart';

@LazySingleton(as: CarBrandRepository)
class CarBrandRepositoryImpl implements CarBrandRepository {
  final CarBrandsRemoteDatasource? dataSource;

  CarBrandRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, List<CarBrand>>> getCarBrands() async =>
      await http.repositoryHandler<List<CarBrand>>(
        result: () async => await dataSource!.getCarBrands(),
      );
}
