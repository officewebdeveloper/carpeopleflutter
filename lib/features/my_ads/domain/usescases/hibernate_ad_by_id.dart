import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/delete_ad_repository.dart';

@injectable
class HibernateAdByAdId {
  final DeleteAdRepository? repository;
  HibernateAdByAdId(this.repository);

  Future<Either<Failure, String>> getData(String? adId, bool type) async {
    return await repository!.hibernateAd(adId, type);
  }
}
