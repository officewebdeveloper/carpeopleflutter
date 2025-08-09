import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/delete_ad_repository.dart';

@injectable
class DeleteAdByAdId {
  final DeleteAdRepository? repository;
  DeleteAdByAdId(this.repository);

  Future<Either<Failure, String>> getData(String? adId) async {
    return await repository!.deleteAd(adId);
  }
}
