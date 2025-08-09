import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:swappy/core/env/env.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/geocode_result.dart';
import '../../domain/repositories/address_repository.dart';
import '../datasources/address_remote_data_source.dart';

@LazySingleton(as: AddressRepository)
class UserAddressRepositoryImpl implements AddressRepository {
  final AddressRemoteDatasoure? dataSource;

  UserAddressRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, GeocodeResult>> getAddressByLatAndLong(
    String lat,
    String long,
  ) async =>
      await http.repositoryHandler<GeocodeResult>(
        result: () async {
          return await dataSource!.getAddressByLatAndLong(
            lat,
            long,
            Env.mapsApi,
          );
        },
      );
}
