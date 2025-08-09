import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/car_brand.dart';

abstract class CarBrandRepository {
  Future<Either<Failure, List<CarBrand>>> getCarBrands();
}
