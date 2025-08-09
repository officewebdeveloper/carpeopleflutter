import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/confirm_change_location_repository.dart';

@injectable
class PostConfirmChangeLocationRequest {
  final ConfirmChangeLocationRepository? repository;

  PostConfirmChangeLocationRequest(this.repository);

  Future<Either<Failure, String>> sendRequest(
    bool confirmation,
    String? swapLocationId,
  ) async {
    return await repository!.confirmChangeLocation(
      confirmation,
      swapLocationId,
    );
  }
}
