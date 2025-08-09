import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/ad_price.dart';
import '../repositories/ad_price_repository.dart';

@injectable
class GetAdPricesById {
  final AdPriceRepository? repository;

  GetAdPricesById(this.repository);

  Future<Either<Failure, List<AdPrice>>> getAdPrice(
    String? adId,
    String userId,
  ) async {
    return await repository!.getAdPrice(adId, userId);
  }
}
