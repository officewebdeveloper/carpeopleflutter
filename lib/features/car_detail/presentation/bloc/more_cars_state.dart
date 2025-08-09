part of 'more_cars_bloc.dart';

abstract class MoreCarsState extends Equatable {
  const MoreCarsState();

  @override
  List<Object> get props => [];
}

class MoreCarsInitial extends MoreCarsState {}

class MoreCarsLoading extends MoreCarsState {}

class MoreCarsLoaded extends MoreCarsState {
  final List<CarAd> moreCars;

  const MoreCarsLoaded({required this.moreCars});

  @override
  List<Object> get props => [moreCars];
}

class MoreCarsError extends MoreCarsState {
  final Failure failure;

  const MoreCarsError({
    required this.failure,
  });

  @override
  List<Object> get props => [
        failure,
      ];
}
