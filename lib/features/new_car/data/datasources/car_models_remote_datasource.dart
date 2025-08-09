import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/car_model.dart';
import '../models/car_model_model.dart';

abstract class CarModelsRemoteDatasource {
  /// Calls the baseUrl/cars/models/{id} endpoint.
  ///
  /// Returns a list of [CarModel] object on success
  /// Throws a [ServerException] for all error codes.
  Future<List<CarModel>> getCarModels(String? id);
}

@LazySingleton(as: CarModelsRemoteDatasource)
class CarModelsRemoteDatasourceImpl implements CarModelsRemoteDatasource {
  CarModelsRemoteDatasourceImpl();

  @override
  Future<List<CarModelModel>> getCarModels(String? id) async =>
      await http.getRequest<List<CarModelModel>>(
        url: AppUrls.carModelsUrl(id),
        headers: await http.getHeaders(),
        onResult: (response) => carModelModelFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
