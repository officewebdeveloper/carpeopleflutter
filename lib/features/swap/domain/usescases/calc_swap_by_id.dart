import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/calc_swap.dart';
import '../repositories/calc_swap_repository.dart';

@injectable
class CalcSwapById {
  final CalcSwapRepository? repository;

  CalcSwapById(this.repository);

  Future<Either<Failure, CalcSwap>> calculateSwap(
    String? senderAdId,
    String? receiverAdId,
    String from,
    String to,
  ) async {
    return await repository!.calculateSwap(
      senderAdId,
      receiverAdId,
      from,
      to,
    );
  }
}
