part of 'location_operation_bloc.dart';

abstract class LocationOperationState extends Equatable {
  const LocationOperationState();

  @override
  List<Object?> get props => [];
}

class LocationOperationInitial extends LocationOperationState {}

class LocationOperationLoading extends LocationOperationState {}

class ChangeLocationLoaded extends LocationOperationState {
  final String locationOperation;

  const ChangeLocationLoaded({required this.locationOperation});

  @override
  List<Object> get props => [locationOperation];
}

class ConfirmChangeLocationLoaded extends LocationOperationState {
  final bool isConfirmed;
  final String? fullName;

  const ConfirmChangeLocationLoaded({
    required this.isConfirmed,
    required this.fullName,
  });

  @override
  List<Object?> get props => [
        isConfirmed,
        fullName,
      ];
}

class CancelChangeLocationLoaded extends LocationOperationState {
  final String? fullName;

  const CancelChangeLocationLoaded({required this.fullName});

  @override
  List<Object?> get props => [fullName];
}

class LocationOperationError extends LocationOperationState {
  final Failure? failure;

  const LocationOperationError({this.failure});

  @override
  List<Object?> get props => [failure];
}
