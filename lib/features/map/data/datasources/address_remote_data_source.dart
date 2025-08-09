import 'dart:convert' as convert;

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/geocode_result.dart';
import '../models/geocode_result_model.dart';

abstract class AddressRemoteDatasoure {
  Future<GeocodeResult> getAddressByLatAndLong(
    String lat,
    String long,
    String abIsAb,
  );
}

@LazySingleton(as: AddressRemoteDatasoure)
class AddressRemoteDatasoureImpl implements AddressRemoteDatasoure {
  AddressRemoteDatasoureImpl();

  @override
  Future<GeocodeResultModel> getAddressByLatAndLong(
    String lat,
    String long,
    String abIsAb,
  ) async =>
      await http.getRequest<GeocodeResultModel>(
        url: AppUrls.geoLocationUrl(lat, long, abIsAb),
        headers: {
          'Content-Type': 'application/json',
        },
        onResult: (response) => GeocodeResultModel.fromRawJson(
          convert.utf8.decode(response.bodyBytes),
        ),
      );
}
