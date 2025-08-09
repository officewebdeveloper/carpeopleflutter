import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../repositories/my_ads_list_repository.dart';

@injectable
class GetMyAdsList {
  final MyAdsListRepository? repository;
  GetMyAdsList(this.repository);

  Future<Either<Failure, List<CarAd>>> getData(String? userId) async {
    return await repository!.getMyAdsList(userId);
  }
}
