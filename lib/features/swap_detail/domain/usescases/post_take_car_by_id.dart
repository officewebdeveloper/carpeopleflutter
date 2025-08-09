import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/take_repository.dart';

@injectable
class PostTakeCarById {
  final TakeRepository? repository;

  PostTakeCarById(this.repository);
  Future<Either<Failure, String>> take(
    String? swapId,
    String? userId,
  ) async {
    return await repository!.take(swapId, userId);
  }
}
