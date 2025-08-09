import 'package:equatable/equatable.dart';

// Address model used to get address from nominatom api
class UserAddress extends Equatable {
  final int? placeId;
  final String? licence;
  final String? osmType;
  final int? osmId;
  final String? lat;
  final String? lon;
  final String? displayName;
  final Address? address;
  final List<String>? boundingbox;

  const UserAddress({
    required this.placeId,
    required this.licence,
    required this.osmType,
    required this.osmId,
    required this.lat,
    required this.lon,
    required this.displayName,
    required this.address,
    required this.boundingbox,
  });

  @override
  List<Object?> get props => [
        placeId,
        licence,
        osmType,
        osmId,
        lat,
        lon,
        displayName,
        address,
        boundingbox,
      ];
}

class Address extends Equatable {
  final String? road;
  final String? suburb;
  final String? town;
  final String? state;
  final String? postcode;
  final String? country;
  final String? countryCode;

  const Address({
    this.road,
    this.suburb,
    this.town,
    this.state,
    this.postcode,
    this.country,
    this.countryCode,
  });

  @override
  List<Object?> get props => [
        road,
        suburb,
        town,
        state,
        postcode,
        country,
        countryCode,
      ];
}
