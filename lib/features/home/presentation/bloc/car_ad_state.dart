part of 'car_ad_bloc.dart';

abstract class CarAdState extends Equatable {
  const CarAdState();

  @override
  List<Object> get props => [];
}

class CarAdInitial extends CarAdState {}

class CarAdLoading extends CarAdState {}

class CarAdLoaded extends CarAdState {
  final CarAd carAd;

  const CarAdLoaded({required this.carAd});

  @override
  List<Object> get props => [carAd];
}

class CarAdError extends CarAdState {
  final Failure failure;

  const CarAdError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
