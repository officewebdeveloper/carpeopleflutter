import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/send_sms_code_repository.dart';

@injectable
class PostSendSmsCode {
  final SendSmsCodeRepository? repository;
  PostSendSmsCode(this.repository);

  Future<Either<Failure, String>> getData(String? phoneNumber) async {
    return await repository!.postSendSmsCode(phoneNumber);
  }
}
