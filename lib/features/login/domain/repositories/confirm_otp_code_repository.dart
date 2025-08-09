import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/phone_confirm.dart';

abstract class ConfirmOtpCodeRepository {
  Future<Either<Failure, PhoneConfirm>> postConfirmOtpCode(
      int otpCode, String? phoneNumber);
}
