import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../repositories/car_condition_repository.dart';

@injectable
class PostUpdateCarConditionById {
  final CarConditionRepository? repository;

  PostUpdateCarConditionById(this.repository);

  Future<Either<Failure, CarAd>> updateCarCondition(
    String? adId,
    Map<String, dynamic> upData,
  ) async {
    return await repository!.updateCarCondition(adId, upData);
  }
}
