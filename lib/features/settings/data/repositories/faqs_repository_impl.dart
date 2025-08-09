import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/faq.dart';
import '../../domain/repositories/faqs_repository.dart';
import '../datasources/faqs_remote_datasource.dart';

@LazySingleton(as: FaqsRepository)
class FaqsRepositoryImpl implements FaqsRepository {
  final FaqsRemoteDatasource? dataSource;
  FaqsRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, List<Faq>>> getFaqsPaginated(
    int lastArrangeId,
    int limit,
  ) async =>
      await http.repositoryHandler<List<Faq>>(
        result: () async => await dataSource!.getFaqsPaginated(
          lastArrangeId,
          limit,
        ),
      );
}
