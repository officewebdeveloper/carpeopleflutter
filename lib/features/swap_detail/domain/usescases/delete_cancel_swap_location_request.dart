import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/cancel_swap_location_repository.dart';

@injectable
class DeleteCancelChangeLocationRequest {
  final CancelChangeLocationRepository? repository;

  DeleteCancelChangeLocationRequest(this.repository);

  Future<Either<Failure, String>> sendRequest(
    String? swapLocationId,
  ) async {
    return await repository!.cancelChangeLocation(
      swapLocationId,
    );
  }
}
