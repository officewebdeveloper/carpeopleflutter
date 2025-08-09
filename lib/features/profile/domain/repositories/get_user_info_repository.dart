import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../profile/domain/entities/user.dart';

abstract class GetUserInfoRepository {
  Future<Either<Failure, User>> getUserInfoById(
    String? id,
  );
}
