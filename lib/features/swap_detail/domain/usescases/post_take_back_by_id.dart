import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/take_back_repository.dart';

@injectable
class PostTakeBackCarById {
  final TakeBackRepository? repository;

  PostTakeBackCarById(this.repository);
  Future<Either<Failure, String>> takeback(
    String? swapId,
    String? userId,
  ) async {
    return await repository!.takeback(swapId, userId);
  }
}
