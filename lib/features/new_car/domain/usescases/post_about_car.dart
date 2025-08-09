import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/step_check.dart';
import '../repositories/post_about_car_repository.dart';

@injectable
class PostAboutCar {
  final PostAboutCarRepository? repository;
  PostAboutCar(this.repository);

  Future<Either<Failure, StepCheck>> getData(
    String trackId,
    String extraDetails,
  ) async {
    return await repository!.sendAboutCar(
      trackId,
      extraDetails,
    );
  }
}
