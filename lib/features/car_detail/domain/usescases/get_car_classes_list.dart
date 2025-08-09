import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/car_class_list.dart';
import '../repositories/car_classes_repository.dart';

@injectable
class GetCarClassesList {
  final CarClassesRepository? repository;

  GetCarClassesList(this.repository);

  Future<Either<Failure, CarClassList>> getCarClasses() async {
    return repository!.getCarClasses();
  }
}
