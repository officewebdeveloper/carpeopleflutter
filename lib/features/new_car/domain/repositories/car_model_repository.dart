import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/car_model.dart';

abstract class CarModelRepository {
  Future<Either<Failure, List<CarModel>>> getCarModels(String? id);
}
