import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/step_check.dart';
import '../repositories/post_availability_dates_repository.dart';

@injectable
class PostSendAvailibilityDates {
  final PostAvailabilityDatesRepository? repository;
  PostSendAvailibilityDates(this.repository);

  Future<Either<Failure, StepCheck>> getData(
    String trackId,
    Map<String, dynamic> data,
  ) async {
    return await repository!.sendAvailabilityDates(trackId, data);
  }
}
