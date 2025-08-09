import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/repositories/bookmark_ad_repository.dart';
import '../datasources/bookmark_remote_datasource.dart';

@LazySingleton(as: BookmarkAdRepository)
class BookmarkAdRepositoryImpl implements BookmarkAdRepository {
  final BookmarkRemoteDatasource? dataSource;

  BookmarkAdRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, CarAd>> bookmarkAd(
    String? adId,
    String userId,
  ) async =>
      await http.repositoryHandler<CarAd>(
        result: () async => await dataSource!.bookmarkAd(
          adId,
          userId,
        ),
      );
}
