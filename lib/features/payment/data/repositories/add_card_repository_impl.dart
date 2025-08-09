import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/credit_card.dart';
import '../../domain/repositories/add_card_repository.dart';
import '../datasources/add_card_remote_datasource.dart';

@LazySingleton(as: AddCardRepository)
class AddCardRepositoryImpl implements AddCardRepository {
  final AddCardRemoteDatasource? datasource;

  AddCardRepositoryImpl({
    required this.datasource,
  });
  @override
  Future<Either<Failure, CreditCard>> addCard(
    String userId,
    Map<String, dynamic> requestData,
  ) async =>
      await http.repositoryHandler<CreditCard>(
        result: () async => await datasource!.addCard(userId, requestData),
      );
}
