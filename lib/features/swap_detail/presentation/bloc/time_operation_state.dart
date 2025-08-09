part of 'time_operation_bloc.dart';

abstract class TimeOperationState extends Equatable {
  const TimeOperationState();

  @override
  List<Object?> get props => [];
}

class TimeOperationInitial extends TimeOperationState {}

class TimeOperationLoading extends TimeOperationState {}

class ExtendTimeLoaded extends TimeOperationState {
  final String timeOperation;

  const ExtendTimeLoaded({required this.timeOperation});

  @override
  List<Object> get props => [timeOperation];
}

class ConfirmExtendTimeLoaded extends TimeOperationState {
  final bool isConfirmed;
  final String? fullName;

  const ConfirmExtendTimeLoaded({
    required this.isConfirmed,
    required this.fullName,
  });

  @override
  List<Object?> get props => [
        fullName,
        isConfirmed,
      ];
}

class CancelExtendTimeLoaded extends TimeOperationState {
  final String timeOperation;

  const CancelExtendTimeLoaded({required this.timeOperation});

  @override
  List<Object> get props => [timeOperation];
}

class TimeOperationError extends TimeOperationState {
  final Failure failure;

  const TimeOperationError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
