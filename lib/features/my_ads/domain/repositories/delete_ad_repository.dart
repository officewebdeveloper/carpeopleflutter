import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class DeleteAdRepository {
  Future<Either<Failure, String>> deleteAd(String? adId);
  Future<Either<Failure, String>> hibernateAd(
    String? adId,
    bool type,
  );
}
