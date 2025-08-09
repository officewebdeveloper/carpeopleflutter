import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/car_class_list.dart';
import '../models/car_class_list_model.dart';

abstract class CarClassesRemoteDatasource {
  Future<CarClassList> getCarClasses();
}

@LazySingleton(as: CarClassesRemoteDatasource)
class CarClassesRemoteDatasourceImpl implements CarClassesRemoteDatasource {
  @override
  Future<CarClassListModel> getCarClasses() async =>
      await http.getRequest<CarClassListModel>(
        url: AppUrls.getCarClassesUrl,
        headers: await http.getHeaders(),
        onResult: (response) => CarClassListModel.fromRawJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
