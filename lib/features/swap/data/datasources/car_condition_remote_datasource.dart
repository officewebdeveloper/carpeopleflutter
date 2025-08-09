import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../home/data/models/car_ad_model.dart';
import '../../../home/domain/entities/car_ad.dart';

abstract class CarConditionRemoteDatasource {
  Future<CarAd> updateCarCondition(
    String? adId,
    Map<String, dynamic> upData,
  );
}

@LazySingleton(as: CarConditionRemoteDatasource)
class CarConditionRemoteDatasourceImpl implements CarConditionRemoteDatasource {
  @override
  Future<CarAdModel> updateCarCondition(
    String? adId,
    Map<String, dynamic> upData,
  ) async =>
      await http.postRequest<CarAdModel>(
        url: AppUrls.updateCarConditionUrl(adId!),
        headers: await http.getHeaders(putJsonHeader: true),
        body: json.encode(upData),
        onResult: (response) => CarAdModel.fromJson(
          jsonDecode(utf8.decode(response.bodyBytes)),
        ),
      );
}
