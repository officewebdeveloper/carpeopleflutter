import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/swap_request.dart';
import '../repositories/send_swap_request_repository.dart';

@injectable
class PostSendSwapRequest {
  final SendSwapRequestRepository? repository;
  PostSendSwapRequest(this.repository);

  Future<Either<Failure, SwapRequest>> getData(
    String userId,
    Map<String, dynamic> swapReqData,
  ) async {
    return await repository!.sendSwapRequest(
      userId,
      swapReqData,
    );
  }
}
