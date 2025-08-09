import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../repositories/more_cars_repository.dart';

@injectable
class GetMoreCarsById {
  final MoreCarsRepository? repository;

  GetMoreCarsById(this.repository);

  Future<Either<Failure, List<CarAd>>> getMoreCars(
    String userId,
    String? adId,
    int type,
  ) async {
    return await repository!.getMoreCars(userId, adId, type);
  }
}
