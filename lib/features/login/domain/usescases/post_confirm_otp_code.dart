import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/phone_confirm.dart';
import '../repositories/confirm_otp_code_repository.dart';

@injectable
class PostConfirmOtpCode {
  final ConfirmOtpCodeRepository? repository;
  PostConfirmOtpCode(this.repository);

  Future<Either<Failure, PhoneConfirm>> getData(
      int otpCode, String? phoneNumber) async {
    return await repository!.postConfirmOtpCode(otpCode, phoneNumber);
  }
}
