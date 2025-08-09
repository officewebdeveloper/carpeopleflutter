import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class FcmTokenRepository {
  Future<Either<Failure, String>> updateFcmToken(
    String userId,
    String? fcmToken,
  );
}
