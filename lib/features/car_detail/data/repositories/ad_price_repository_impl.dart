import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/ad_price.dart';
import '../../domain/repositories/ad_price_repository.dart';
import '../datasources/ad_price_remote_datasource.dart';

@LazySingleton(as: AdPriceRepository)
class AdPriceRepositoryImpl implements AdPriceRepository {
  final AdPriceRemoteDatasource? datasource;

  AdPriceRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, List<AdPrice>>> getAdPrice(
    String? adId,
    String userId,
  ) async =>
      await http.repositoryHandler<List<AdPrice>>(
        result: () async => await datasource!.getAdPrice(adId, userId),
      );
}
