import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../new_car/data/models/area_list.dart';
import '../models/area_list_model.dart';

abstract class AreasRemoteDatasource {
  Future<AreaList> getAreas();
}

@LazySingleton(as: AreasRemoteDatasource)
class AreasRemoteDatasourceImpl implements AreasRemoteDatasource {
  @override
  Future<AreaListModel> getAreas() async =>
      await http.getRequest<AreaListModel>(
        url: AppUrls.areasUrl,
        headers: await http.getHeaders(),
        onResult: (response) => AreaListModel.fromRawJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
