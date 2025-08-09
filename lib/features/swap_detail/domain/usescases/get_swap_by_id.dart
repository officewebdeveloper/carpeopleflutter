import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../repositories/swap_repository.dart';

@injectable
class GetSwapById {
  final SwapRepository? repository;

  GetSwapById(this.repository);

  Future<Either<Failure, SwapRequest>> getSwap(String? swapId) async {
    return repository!.getSwap(swapId);
  }
}
