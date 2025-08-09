import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/credit_card.dart';
import '../repositories/get_cards_repository.dart';

@injectable
class GetCardsByUserId {
  final GetCardsRepository? repository;

  GetCardsByUserId(this.repository);

  Future<Either<Failure, List<CreditCard>>> getCards(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async {
    return await repository!.getCards(userId, direction, limit, sinceTimestamp);
  }
}
