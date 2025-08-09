import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/car_brand.dart';
import '../repositories/car_brand_repository.dart';

@injectable
class GetCarBrands {
  final CarBrandRepository? repository;
  GetCarBrands(this.repository);

  Future<Either<Failure, List<CarBrand>>> getData() async {
    return await repository!.getCarBrands();
  }
}
