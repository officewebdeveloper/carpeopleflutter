import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/credit_card.dart';
import '../../domain/repositories/get_cards_repository.dart';
import '../datasources/get_cards_remote_datasource.dart';

@LazySingleton(as: GetCardsRepository)
class GetCardsRepositoryImpl implements GetCardsRepository {
  final GetCardsRemoteDatasource? datasource;

  GetCardsRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, List<CreditCard>>> getCards(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async =>
      http.repositoryHandler<List<CreditCard>>(
        result: () async => await datasource!.getCards(
          userId,
          direction,
          limit,
          sinceTimestamp,
        ),
      );
}
