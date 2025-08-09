import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/credit_card.dart';
import '../repositories/update_card_repository.dart';

@injectable
class PutUpdateCardById {
  final UpdateCardRepository? repository;

  PutUpdateCardById(this.repository);

  Future<Either<Failure, CreditCard>> updateCard(
    String userId,
    String? cardId,
    Map<String, dynamic> requestData,
  ) async {
    return await repository!.updateCard(
      userId,
      cardId,
      requestData,
    );
  }
}
