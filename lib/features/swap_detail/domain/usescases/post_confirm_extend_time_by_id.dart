import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/confirm_extend_time_repository.dart';

@injectable
class PostConfirmExtendTimeById {
  final ConfirmExtendTimeRepository? repository;

  PostConfirmExtendTimeById(this.repository);

  Future<Either<Failure, String>> confirmExtendTime(
    String? extendTimeId,
    String? swapId,
    bool confirmation,
  ) async {
    return await repository!.confirmExtendTimeRequest(
      extendTimeId,
      swapId,
      confirmation,
    );
  }
}
