import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/delete_card_repository.dart';
import '../datasources/delete_card_remote_datasource.dart';

@LazySingleton(as: DeleteCardRepository)
class DeleteCardRepositoryImpl implements DeleteCardRepository {
  final DeleteCardRemoteDatasource? datasource;

  DeleteCardRepositoryImpl({
    required this.datasource,
  });
  @override
  Future<Either<Failure, String>> deleteCard(
    String? cardId,
  ) async =>
      await http.repositoryHandler(
        result: () async => await datasource!.deleteCard(cardId),
      );
}
