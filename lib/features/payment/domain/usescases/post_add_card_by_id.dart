import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/credit_card.dart';
import '../repositories/add_card_repository.dart';

@injectable
class PostAddCardById {
  final AddCardRepository? repository;

  PostAddCardById(this.repository);

  Future<Either<Failure, CreditCard>> addCard(
      String userId, Map<String, dynamic> requestData) async {
    return await repository!.addCard(
      userId,
      requestData,
    );
  }
}
