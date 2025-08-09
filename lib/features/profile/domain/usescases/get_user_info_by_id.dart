import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/user.dart';
import '../repositories/get_user_info_repository.dart';

@injectable
class GetUserInfoById {
  final GetUserInfoRepository? repository;
  GetUserInfoById(this.repository);

  Future<Either<Failure, User>> getData(
    String? id,
  ) async {
    return await repository!.getUserInfoById(id);
  }
}
