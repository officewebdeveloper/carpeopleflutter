part of 'search_ads_bloc.dart';

abstract class SearchAdsState extends Equatable {
  const SearchAdsState();

  @override
  List<Object> get props => [];
}

class SearchAdsInitial extends SearchAdsState {}

class SearchAdsLoading extends SearchAdsState {}

class SearchNextAdsLoading extends SearchAdsState {}

class SearchAdsLoaded extends SearchAdsState {
  final List<CarAd> carSearchAds;

  const SearchAdsLoaded({required this.carSearchAds});

  @override
  List<Object> get props => [carSearchAds];
}

class SearchAdsError extends SearchAdsState {
  final Failure failure;

  const SearchAdsError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
