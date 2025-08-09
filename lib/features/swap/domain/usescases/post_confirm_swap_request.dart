import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/swap_request.dart';
import '../repositories/confirm_swap_request_repository.dart';

@injectable
class PostConfirmSwapRequest {
  final ConfirmSwapRequestRepository? repository;
  PostConfirmSwapRequest(this.repository);

  Future<Either<Failure, SwapRequest>> getData(
    String? swapId,
    bool isAccepted,
  ) async {
    return await repository!.confirmSwapRequest(
      swapId,
      isAccepted,
    );
  }
}
