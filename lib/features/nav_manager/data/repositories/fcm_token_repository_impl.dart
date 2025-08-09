import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/fcm_token_repository.dart';
import '../datasources/fcm_token_remote_datasource.dart';

@LazySingleton(as: FcmTokenRepository)
class FcmTokenRepositoryImpl implements FcmTokenRepository {
  final FcmTokenRemoteDatasource? datasource;

  FcmTokenRepositoryImpl({
    required this.datasource,
  });
  @override
  Future<Either<Failure, String>> updateFcmToken(
    String userId,
    String? fcmToken,
  ) async =>
      await http.repositoryHandler<String>(
        result: () async => await datasource!.updateFcmToken(userId, fcmToken),
      );
}
