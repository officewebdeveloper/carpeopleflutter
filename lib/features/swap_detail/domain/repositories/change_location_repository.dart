import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class ChangeLocationRepository {
  Future<Either<Failure, String>> createChangeLocationRequest(
    String? userId,
    Map<String, dynamic> requestData,
  );
}
