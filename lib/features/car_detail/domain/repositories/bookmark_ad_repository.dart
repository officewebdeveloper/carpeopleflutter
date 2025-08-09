import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';

abstract class BookmarkAdRepository {
  Future<Either<Failure, CarAd>> bookmarkAd(
    String? adId,
    String userId,
  );
}
