import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/step_check.dart';
import '../repositories/post_swap_details_repository.dart';

@injectable
class PostSwapDetails {
  final PostSwapDetailsRepository? repository;
  PostSwapDetails(this.repository);

  Future<Either<Failure, StepCheck>> getData(
    String trackId,
    Map<String, dynamic> data,
  ) async {
    return await repository!.sendSwapDetails(
      trackId,
      data,
    );
  }
}
