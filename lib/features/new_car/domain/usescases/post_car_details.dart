import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/step_check.dart';
import '../repositories/post_car_details_repository.dart';

@injectable
class PostCarDetails {
  final PostCarDetailsRepository? repository;
  PostCarDetails(this.repository);

  Future<Either<Failure, StepCheck>> getData(
    String trackId,
    Map<String, dynamic> data,
  ) async {
    return await repository!.sendCarDetails(
      trackId,
      data,
    );
  }
}
