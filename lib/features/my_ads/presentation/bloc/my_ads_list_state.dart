part of 'my_ads_list_bloc.dart';

abstract class MyAdsListState extends Equatable {
  const MyAdsListState();

  @override
  List<Object> get props => [];
}

class MyAdsListInitial extends MyAdsListState {}

class MyAdsListLoading extends MyAdsListState {}

class MyAdsListLoaded extends MyAdsListState {
  final List<CarAd> myAdsList;

  const MyAdsListLoaded({required this.myAdsList});

  @override
  List<Object> get props => [myAdsList];
}

class MyAdsListError extends MyAdsListState {
  final Failure failure;

  const MyAdsListError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
