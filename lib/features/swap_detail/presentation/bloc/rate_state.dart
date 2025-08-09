part of 'rate_bloc.dart';

abstract class RateState extends Equatable {
  const RateState();

  @override
  List<Object> get props => [];
}

class RateInitial extends RateState {}

class RateLoading extends RateState {}

class RateLoaded extends RateState {
  final String result;

  const RateLoaded({
    required this.result,
  });

  @override
  List<Object> get props => [
        result,
      ];
}

class RateError extends RateState {
  final Failure failure;

  const RateError({required this.failure});

  @override
  List<Object> get props => [failure];
}
