import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/geocode_result.dart';
import '../repositories/address_repository.dart';

@injectable
class GetAddressByLatAndLong {
  final AddressRepository? repository;
  GetAddressByLatAndLong(this.repository);

  Future<Either<Failure, GeocodeResult>> getData(
      String lat, String long) async {
    return await repository!.getAddressByLatAndLong(lat, long);
  }
}
