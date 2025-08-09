import 'dart:convert';

import '../../domain/entities/geocode_result.dart';

class GeocodeResultModel extends GeocodeResult {
  const GeocodeResultModel({
    List<Result>? results,
  }) : super(results: results);

  factory GeocodeResultModel.fromRawJson(String str) =>
      GeocodeResultModel.fromJson(json.decode(str));

  factory GeocodeResultModel.fromJson(Map<String, dynamic> json) =>
      GeocodeResultModel(
        results: List<ResultModel>.from(
            json["results"].map((x) => ResultModel.fromJson(x))),
      );

  @override
  List<Object?> get props => [
        results,
      ];
}

class ResultModel extends Result {
  const ResultModel({
    List<AddressComponentModel>? addressComponents,
    String? formattedAddress,
    GeometryModel? geometry,
    String? placeId,
    List<String>? types,
  }) : super(
          addressComponents: addressComponents,
          formattedAddress: formattedAddress,
          geometry: geometry,
          placeId: placeId,
          types: types,
        );

  factory ResultModel.fromRawJson(String str) =>
      ResultModel.fromJson(json.decode(str));

  factory ResultModel.fromJson(Map<String, dynamic> json) => ResultModel(
        addressComponents: List<AddressComponentModel>.from(
            json["address_components"]
                .map((x) => AddressComponentModel.fromJson(x))),
        formattedAddress: json["formatted_address"],
        geometry: GeometryModel.fromJson(json["geometry"]),
        placeId: json["place_id"],
        types: List<String>.from(json["types"].map((x) => x)),
      );

  @override
  List<Object?> get props => [
        addressComponents,
        formattedAddress,
        geometry,
        placeId,
        types,
      ];
}

class AddressComponentModel extends AddressComponent {
  const AddressComponentModel({
    String? longName,
    String? shortName,
    List<String>? types,
  }) : super(
          longName: longName,
          shortName: shortName,
          types: types,
        );

  factory AddressComponentModel.fromRawJson(String str) =>
      AddressComponentModel.fromJson(json.decode(str));

  factory AddressComponentModel.fromJson(Map<String, dynamic> json) =>
      AddressComponentModel(
        longName: json["long_name"],
        shortName: json["short_name"],
        types: List<String>.from(json["types"].map((x) => x)),
      );

  @override
  Map<String, dynamic> toJson() => {
        "long_name": longName,
        "short_name": shortName,
        "types": List<dynamic>.from(types!.map((x) => x)),
      };

  @override
  List<Object?> get props => [
        longName,
        shortName,
        types,
      ];
}

class GeometryModel extends Geometry {
  const GeometryModel({
    LocationModel? location,
    String? locationType,
    ViewportModel? viewport,
  }) : super(
          location: location,
          locationType: locationType,
          viewport: viewport,
        );

  factory GeometryModel.fromRawJson(String str) =>
      GeometryModel.fromJson(json.decode(str));

  factory GeometryModel.fromJson(Map<String, dynamic> json) => GeometryModel(
        location: LocationModel.fromJson(json["location"]),
        locationType: json["location_type"],
        viewport: ViewportModel.fromJson(json["viewport"]),
      );

  @override
  List<Object?> get props => [
        location,
        locationType,
        viewport,
      ];
}

class LocationModel extends Location {
  const LocationModel({
    double? lat,
    double? lng,
  }) : super(
          lat: lat,
          lng: lng,
        );

  factory LocationModel.fromRawJson(String str) =>
      LocationModel.fromJson(json.decode(str));

  factory LocationModel.fromJson(Map<String, dynamic> json) => LocationModel(
        lat: json["lat"].toDouble(),
        lng: json["lng"].toDouble(),
      );

  @override
  List<Object?> get props => [
        lat,
        lng,
      ];
}

class ViewportModel extends Viewport {
  const ViewportModel({
    LocationModel? northeast,
    LocationModel? southwest,
  }) : super(
          northeast: northeast,
          southwest: southwest,
        );

  factory ViewportModel.fromRawJson(String str) =>
      ViewportModel.fromJson(json.decode(str));

  factory ViewportModel.fromJson(Map<String, dynamic> json) => ViewportModel(
        northeast: LocationModel.fromJson(json["northeast"]),
        southwest: LocationModel.fromJson(json["southwest"]),
      );

  @override
  List<Object?> get props => [
        northeast,
        southwest,
      ];
}
