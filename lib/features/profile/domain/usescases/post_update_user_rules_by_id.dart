import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/edit_user_repository.dart';

@injectable
class PostUpdateUserRulesById {
  final EditUserRepository? repository;

  PostUpdateUserRulesById(this.repository);

  Future<Either<Failure, String>> updateUserRules(
    String id,
    String rules,
  ) async {
    return await repository!.updateUserRules(id, rules);
  }
}
