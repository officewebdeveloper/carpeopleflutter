import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/cancel_swap_request_repository.dart';

@injectable
class DeleteCancelSwapRequest {
  final CancelSwapRequestRepository? repository;
  DeleteCancelSwapRequest(this.repository);

  Future<Either<Failure, String>> getData(
    String? swapId,
  ) async {
    return await repository!.cancelSwapRequest(swapId);
  }
}
