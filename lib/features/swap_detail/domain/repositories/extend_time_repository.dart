import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class ExtendTimeRepository {
  Future<Either<Failure, String>> sendExtendTimeRequest(
    String? userId,
    Map<String, dynamic> requestData,
  );
}
