import 'dart:convert';

import 'package:equatable/equatable.dart';

class GeocodeResult extends Equatable {
  const GeocodeResult({
    required this.results,
  });

  final List<Result>? results;

  GeocodeResult copyWith({
    List<Result>? results,
  }) =>
      GeocodeResult(
        results: results ?? this.results,
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "results": List<dynamic>.from(results!.map((x) => x.toJson())),
      };

  @override
  List<Object?> get props => [
        results,
      ];
}

class Result extends Equatable {
  const Result({
    required this.addressComponents,
    required this.formattedAddress,
    required this.geometry,
    required this.placeId,
    required this.types,
  });

  final List<AddressComponent>? addressComponents;
  final String? formattedAddress;
  final Geometry? geometry;
  final String? placeId;
  final List<String>? types;

  Result copyWith({
    List<AddressComponent>? addressComponents,
    String? formattedAddress,
    Geometry? geometry,
    String? placeId,
    List<String>? types,
  }) =>
      Result(
        addressComponents: addressComponents ?? this.addressComponents,
        formattedAddress: formattedAddress ?? this.formattedAddress,
        geometry: geometry ?? this.geometry,
        placeId: placeId ?? this.placeId,
        types: types ?? this.types,
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "address_components":
            List<dynamic>.from(addressComponents!.map((x) => x.toJson())),
        "formatted_address": formattedAddress,
        "geometry": geometry!.toJson(),
        "place_id": placeId,
        "types": List<dynamic>.from(types!.map((x) => x)),
      };

  @override
  List<Object?> get props => [
        addressComponents,
        formattedAddress,
        geometry,
        placeId,
        types,
      ];
}

class AddressComponent extends Equatable {
  const AddressComponent({
    required this.longName,
    required this.shortName,
    required this.types,
  });

  final String? longName;
  final String? shortName;
  final List<String>? types;

  AddressComponent copyWith({
    String? longName,
    String? shortName,
    List<String>? types,
  }) =>
      AddressComponent(
        longName: longName ?? this.longName,
        shortName: shortName ?? this.shortName,
        types: types ?? this.types,
      );

  String toRawJson() => json.encode(toJson());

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

class Geometry extends Equatable {
  const Geometry({
    required this.location,
    required this.locationType,
    required this.viewport,
  });

  final Location? location;
  final String? locationType;
  final Viewport? viewport;

  Geometry copyWith({
    Location? location,
    String? locationType,
    Viewport? viewport,
  }) =>
      Geometry(
        location: location ?? this.location,
        locationType: locationType ?? this.locationType,
        viewport: viewport ?? this.viewport,
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "location": location!.toJson(),
        "location_type": locationType,
        "viewport": viewport!.toJson(),
      };

  @override
  List<Object?> get props => [
        location,
        locationType,
        viewport,
      ];
}

class Location extends Equatable {
  const Location({
    required this.lat,
    required this.lng,
  });

  final double? lat;
  final double? lng;

  Location copyWith({
    double? lat,
    double? lng,
  }) =>
      Location(
        lat: lat ?? this.lat,
        lng: lng ?? this.lng,
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "lat": lat,
        "lng": lng,
      };

  @override
  List<Object?> get props => [
        lat,
        lng,
      ];
}

class Viewport extends Equatable {
  const Viewport({
    required this.northeast,
    required this.southwest,
  });

  final Location? northeast;
  final Location? southwest;

  Viewport copyWith({
    Location? northeast,
    Location? southwest,
  }) =>
      Viewport(
        northeast: northeast ?? this.northeast,
        southwest: southwest ?? this.southwest,
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "northeast": northeast!.toJson(),
        "southwest": southwest!.toJson(),
      };

  @override
  List<Object?> get props => [
        northeast,
        southwest,
      ];
}
