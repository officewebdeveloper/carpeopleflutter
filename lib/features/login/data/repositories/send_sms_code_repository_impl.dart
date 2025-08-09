import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/send_sms_code_repository.dart';
import '../datasources/send_sms_code_remote_datasource.dart';

@LazySingleton(as: SendSmsCodeRepository)
class SendSmsCodeRepositoryImpl implements SendSmsCodeRepository {
  final SendSmsCodeRemoteDatasoure? dataSource;

  SendSmsCodeRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, String>> postSendSmsCode(String? phoneNumber) async =>
      await http.repositoryHandler<String>(
        result: () async => await dataSource!.postSendSmsCode(phoneNumber),
      );
}
