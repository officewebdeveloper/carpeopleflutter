import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../profile/domain/entities/user.dart';
import '../repositories/complete_user_signup_repository.dart';

@injectable
class PostCompleteUserSignup {
  final CompleteUserSignupRepository? repository;
  PostCompleteUserSignup(this.repository);

  Future<Either<Failure, User>> getData(
    String id,
    String fullName,
    String phoneNumber,
  ) async {
    return await repository!.postCompleteUserSignup(
      id,
      fullName,
      phoneNumber,
    );
  }
}
