import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/credit_card.dart';
import '../../domain/repositories/update_card_repository.dart';
import '../datasources/update_card_remote_datasource.dart';

@LazySingleton(as: UpdateCardRepository)
class UpdateCardRepositoryImpl implements UpdateCardRepository {
  final UpdateCardRemoteDatasource? datasource;

  UpdateCardRepositoryImpl({
    required this.datasource,
  });
  @override
  Future<Either<Failure, CreditCard>> updateCard(
    String userId,
    String? cardId,
    Map<String, dynamic> requestData,
  ) async =>
      await http.repositoryHandler<CreditCard>(
        result: () async => await datasource!.updateCard(
          userId,
          cardId,
          requestData,
        ),
      );
}
