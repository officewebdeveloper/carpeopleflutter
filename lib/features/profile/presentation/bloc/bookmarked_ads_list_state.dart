part of 'bookmarked_ads_list_bloc.dart';

abstract class BookmarkedAdsListState extends Equatable {
  const BookmarkedAdsListState();

  @override
  List<Object> get props => [];
}

class BookmarkedAdsListInitial extends BookmarkedAdsListState {}

class BookmarkedAdsListLoading extends BookmarkedAdsListState {}

class BookmarkedAdsNextListLoading extends BookmarkedAdsListState {}

class BookmarkedAdsListLoaded extends BookmarkedAdsListState {
  final List<CarAd> bookmarkedAdsList;

  const BookmarkedAdsListLoaded({required this.bookmarkedAdsList});

  @override
  List<Object> get props => [bookmarkedAdsList];
}

class BookmarkedAdsListError extends BookmarkedAdsListState {
  final Failure failure;

  const BookmarkedAdsListError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
