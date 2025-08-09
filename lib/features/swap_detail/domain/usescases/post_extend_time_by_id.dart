import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/extend_time_repository.dart';

@injectable
class PostExtendTimeById {
  final ExtendTimeRepository? repository;

  PostExtendTimeById(this.repository);

  Future<Either<Failure, String>> sendExtendTimeRequest(
    String? userId,
    Map<String, dynamic> requestData,
  ) async {
    return await repository!.sendExtendTimeRequest(userId, requestData);
  }
}
