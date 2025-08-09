import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/car_class_list.dart';

abstract class CarClassesRepository {
  Future<Either<Failure, CarClassList>> getCarClasses();
}
