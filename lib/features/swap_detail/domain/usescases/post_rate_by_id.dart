import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/rate_repository.dart';

@injectable
class PostRateById {
  final RateRepository? repository;

  PostRateById(this.repository);

  Future<Either<Failure, String>> rate(
    String? receiverUserId,
    String? scorerUserId,
    String comment,
    int score,
    String? swapId,
  ) async {
    return await repository!.rate(
      receiverUserId,
      scorerUserId,
      comment,
      score,
      swapId,
    );
  }
}
