part of 'bookmarked_ads_list_bloc.dart';

abstract class BookmarkedAdsListEvent extends Equatable {
  const BookmarkedAdsListEvent();

  @override
  List<Object> get props => [];
}

class GetBookmarkedAdsListEvent extends BookmarkedAdsListEvent {
  final String userId;

  const GetBookmarkedAdsListEvent(this.userId);

  @override
  List<Object> get props => [userId];
}

class GetNextBookmarkedAdsListEvent extends BookmarkedAdsListEvent {
  final String userId;

  const GetNextBookmarkedAdsListEvent(this.userId);

  @override
  List<Object> get props => [userId];
}
