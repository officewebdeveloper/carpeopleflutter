import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../new_car/data/models/area_list.dart';

abstract class AreasRepository {
  Future<Either<Failure, AreaList>> getAreas();
}
