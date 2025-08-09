import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/start_ad.dart';
import '../repositories/start_ad_repository.dart';

@injectable
class GetStartAdByUid {
  final StartAdRepository? repository;
  GetStartAdByUid(this.repository);

  Future<Either<Failure, StartAd>> getData(String uid) async {
    return await repository!.startAdByUid(uid);
  }
}
