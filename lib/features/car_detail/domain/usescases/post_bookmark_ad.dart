import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../repositories/bookmark_ad_repository.dart';

@injectable
class PostBookmarkAd {
  final BookmarkAdRepository? repository;
  PostBookmarkAd(this.repository);

  Future<Either<Failure, CarAd>> getData(
    String? adId,
    String userId,
  ) async {
    return await repository!.bookmarkAd(adId, userId);
  }
}
