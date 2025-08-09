import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/car_model.dart';
import '../repositories/car_model_repository.dart';

@injectable
class GetCarModels {
  final CarModelRepository? repository;
  GetCarModels(this.repository);

  Future<Either<Failure, List<CarModel>>> getData(String? id) async {
    return await repository!.getCarModels(id);
  }
}
