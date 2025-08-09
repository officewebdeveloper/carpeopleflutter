import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/geocode_result.dart';

abstract class AddressRepository {
  Future<Either<Failure, GeocodeResult>> getAddressByLatAndLong(
    String lat,
    String long,
  );
}
