part of 'user_address_bloc.dart';

abstract class UserAddressState extends Equatable {
  const UserAddressState();

  @override
  List<Object> get props => [];
}

class UserAddressInitial extends UserAddressState {}

class UserAddressLoading extends UserAddressState {}

class UserAddressLoaded extends UserAddressState {
  final GeocodeResult userAddress;

  const UserAddressLoaded({required this.userAddress});

  @override
  List<Object> get props => [userAddress];
}

class UserAddressError extends UserAddressState {
  final Failure failure;

  const UserAddressError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
