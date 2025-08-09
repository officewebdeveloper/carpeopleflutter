import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/cancel_extend_time_repository.dart';

@injectable
class PostCancelExtendTimeById {
  final CancelExtendTimeRepository? repository;

  PostCancelExtendTimeById(this.repository);

  Future<Either<Failure, String>> cancelExtendTime(
    String? extendTimeId,
  ) async {
    return await repository!.cancelExtendTimeRequest(
      extendTimeId,
    );
  }
}
