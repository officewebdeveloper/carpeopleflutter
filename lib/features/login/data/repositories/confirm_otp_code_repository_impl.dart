import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/phone_confirm.dart';
import '../../domain/repositories/confirm_otp_code_repository.dart';
import '../datasources/confirm_otp_code_remote_datasource.dart';

@LazySingleton(as: ConfirmOtpCodeRepository)
class ConfirmOtpCodeRepositoryImpl implements ConfirmOtpCodeRepository {
  final ConfirmOtpCodeRemoteDatasoure? dataSource;

  ConfirmOtpCodeRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, PhoneConfirm>> postConfirmOtpCode(
    int otpCode,
    String? phoneNumber,
  ) async =>
      await http.repositoryHandler<PhoneConfirm>(
        result: () async =>
            await dataSource!.postConfirmOtpCode(otpCode, phoneNumber),
      );
}
