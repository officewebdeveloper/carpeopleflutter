import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/delete_card_repository.dart';

@injectable
class DeleteCardById {
  final DeleteCardRepository? repository;

  DeleteCardById(this.repository);

  Future<Either<Failure, String>> deleteCard(String? cardId) async {
    return await repository!.deleteCard(
      cardId,
    );
  }
}
