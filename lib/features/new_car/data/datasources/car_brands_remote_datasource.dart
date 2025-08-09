import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/car_brand.dart';
import '../models/car_brand_model.dart';

abstract class CarBrandsRemoteDatasource {
  /// Calls the baseUrl/cars/brands endpoint.
  ///
  /// Returns a list of [CarBrand] object on success
  /// Throws a [ServerException] for all error codes.
  Future<List<CarBrand>> getCarBrands();
}

@LazySingleton(as: CarBrandsRemoteDatasource)
class CarBrandsRemoteDatasourceImpl implements CarBrandsRemoteDatasource {
  CarBrandsRemoteDatasourceImpl();

  @override
  Future<List<CarBrandModel>> getCarBrands() async =>
      await http.getRequest<List<CarBrandModel>>(
        url: AppUrls.carBrandsUrl,
        headers: await http.getHeaders(),
        onResult: (response) => carBrandModelFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
