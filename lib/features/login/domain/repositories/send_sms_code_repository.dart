import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class SendSmsCodeRepository {
  Future<Either<Failure, String>> postSendSmsCode(String? phoneNumber);
}
