import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/start_ad.dart';

abstract class StartAdRepository {
  Future<Either<Failure, StartAd>> startAdByUid(String uid);
}
