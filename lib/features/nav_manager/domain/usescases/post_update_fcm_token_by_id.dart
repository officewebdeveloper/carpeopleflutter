import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/fcm_token_repository.dart';

@injectable
class PostUpdateFcmTokenById {
  final FcmTokenRepository? repository;

  PostUpdateFcmTokenById(this.repository);

  Future<Either<Failure, String>> updateFcmToken(
    String userId,
    String? fcmToken,
  ) async {
    return await repository!.updateFcmToken(userId, fcmToken);
  }
}
