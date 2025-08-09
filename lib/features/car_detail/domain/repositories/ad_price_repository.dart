import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/ad_price.dart';

abstract class AdPriceRepository {
  Future<Either<Failure, List<AdPrice>>> getAdPrice(
    String? adId,
    String userId,
  );
}
