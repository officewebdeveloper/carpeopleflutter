import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../new_car/data/models/area_list.dart';
import '../repositories/areas_repository.dart';

@injectable
class GetAreas {
  final AreasRepository? repository;

  GetAreas(this.repository);

  Future<Either<Failure, AreaList>> getAreas() async {
    return await repository!.getAreas();
  }
}
