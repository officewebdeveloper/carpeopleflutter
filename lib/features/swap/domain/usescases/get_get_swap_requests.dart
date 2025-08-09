import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/swap_request.dart';
import '../repositories/get_swap_requests_repository.dart';

@injectable
class GetGetSwapRequests {
  final GetSwapRequestsRepository? repository;
  GetGetSwapRequests(this.repository);

  Future<Either<Failure, List<SwapRequest>>> getData(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async {
    return await repository!.getSwapRequests(
      userId,
      direction,
      limit,
      sinceTimestamp,
    );
  }
}
