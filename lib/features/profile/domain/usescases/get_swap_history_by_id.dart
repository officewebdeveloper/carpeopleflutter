import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../repositories/swap_history_repository.dart';

@injectable
class GetSwapHistoryById {
  final SwapHistoryRepository? repository;

  GetSwapHistoryById(this.repository);

  Future<Either<Failure, List<SwapRequest>>> getSwapHistory(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
    bool? needComment,
  ) async {
    return await repository!.getSwapHistory(
      userId,
      direction,
      limit,
      sinceTimestamp,
      needComment,
    );
  }
}
