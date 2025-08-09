import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/change_location_repository.dart';

@injectable
class PostChangeLocationRequest {
  final ChangeLocationRepository? repository;

  PostChangeLocationRequest(this.repository);

  Future<Either<Failure, String>> sendRequest(
    String? userId,
    Map<String, dynamic> requestData,
  ) async {
    return await repository!.createChangeLocationRequest(
      userId,
      requestData,
    );
  }
}
