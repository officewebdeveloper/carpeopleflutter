part of 'my_ads_bloc.dart';

abstract class MyAdsState extends Equatable {
  const MyAdsState();

  @override
  List<Object> get props => [];
}

class MyAdsInitial extends MyAdsState {}

class MyAdsLoading extends MyAdsState {}

class MyAdsLoaded extends MyAdsState {
  final List<CarAd> myAdsList;

  const MyAdsLoaded({required this.myAdsList});

  @override
  List<Object> get props => [myAdsList];
}

class MyAdsError extends MyAdsState {
  final Failure failure;

  const MyAdsError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
