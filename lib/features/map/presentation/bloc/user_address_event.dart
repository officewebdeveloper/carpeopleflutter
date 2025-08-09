part of 'user_address_bloc.dart';

abstract class UserAddressEvent extends Equatable {
  const UserAddressEvent();

  @override
  List<Object> get props => [];
}

class GetAddressByLatAndLongEvent extends UserAddressEvent {
  final String lat;
  final String long;

  const GetAddressByLatAndLongEvent(this.lat, this.long);

  @override
  List<Object> get props => [lat, long];
}
