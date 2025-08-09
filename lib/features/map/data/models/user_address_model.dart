import '../../domain/entities/user_address.dart';

class UserAddressModel extends UserAddress {
  const UserAddressModel({
    int? placeId,
    String? licence,
    String? osmType,
    int? osmId,
    String? lat,
    String? lon,
    String? displayName,
    AddressModel? address,
    List<String>? boundingbox,
  }) : super(
            placeId: placeId,
            licence: licence,
            osmType: osmType,
            osmId: osmId,
            lat: lat,
            lon: lon,
            displayName: displayName,
            address: address,
            boundingbox: boundingbox);

  factory UserAddressModel.fromJson(Map<String, dynamic> json) {
    return UserAddressModel(
      placeId: json['place_id'],
      licence: json['licence'],
      osmType: json['osm_type'],
      osmId: json['osm_id'],
      lat: json['lat'],
      lon: json['lon'],
      displayName: json['display_name'],
      address: json['address'] != null
          ? AddressModel.fromJson(json['address'])
          : null,
      boundingbox: json['boundingbox'].cast<String>(),
    );
  }
}

class AddressModel extends Address {
  const AddressModel(
      {String? road,
      String? suburb,
      String? town,
      String? state,
      String? postcode,
      String? country,
      String? countryCode})
      : super(
            road: road,
            suburb: suburb,
            town: town,
            state: state,
            postcode: postcode,
            country: country,
            countryCode: countryCode);

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
        road: json['road'],
        suburb: json['suburb'],
        town: json['town'],
        state: json['state'],
        postcode: json['postcode'],
        country: json['country'],
        countryCode: json['country_code']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['road'] = road;
    data['suburb'] = suburb;
    data['town'] = town;
    data['state'] = state;
    data['postcode'] = postcode;
    data['country'] = country;
    data['country_code'] = countryCode;
    return data;
  }
}
