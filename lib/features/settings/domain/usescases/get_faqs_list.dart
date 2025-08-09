import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/faq.dart';
import '../repositories/faqs_repository.dart';

@injectable
class GetFaqsList {
  final FaqsRepository? repository;
  GetFaqsList(this.repository);

  Future<Either<Failure, List<Faq>>> getData(
    int lastArrangeId,
    int limit,
  ) async {
    return await repository!.getFaqsPaginated(lastArrangeId, limit);
  }
}
