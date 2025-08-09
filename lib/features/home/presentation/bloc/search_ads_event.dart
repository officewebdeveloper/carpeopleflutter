part of 'search_ads_bloc.dart';

abstract class SearchAdsEvent extends Equatable {
  const SearchAdsEvent();

  @override
  List<Object> get props => [];
}

class PostSearchAdsEvent extends SearchAdsEvent {
  final String userId;
  final String query;
  final String adId;

  const PostSearchAdsEvent(
    this.userId,
    this.query,
    this.adId,
  );

  @override
  List<Object> get props => [
        userId,
        query,
        adId,
      ];
}

class PostNextSearchAdsEvent extends SearchAdsEvent {
  final String userId;
  final String query;
  final String adId;

  const PostNextSearchAdsEvent(
    this.userId,
    this.query,
    this.adId,
  );

  @override
  List<Object> get props => [
        userId,
        query,
        adId,
      ];
}

class ResetSearchAdsEvent extends SearchAdsEvent {
  const ResetSearchAdsEvent();

  @override
  List<Object> get props => [];
}
