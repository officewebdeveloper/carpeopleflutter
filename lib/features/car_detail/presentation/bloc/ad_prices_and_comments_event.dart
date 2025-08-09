part of 'ad_prices_and_comments_bloc.dart';

abstract class AdPricesAndCommentsEvent extends Equatable {
  const AdPricesAndCommentsEvent();

  @override
  List<Object?> get props => [];
}

class GetAdPricesAndCommentsEvent extends AdPricesAndCommentsEvent {
  final String? adId;
  final String userId;
  final String commentsUserId;

  const GetAdPricesAndCommentsEvent(
    this.adId,
    this.userId,
    this.commentsUserId,
  );

  @override
  List<Object?> get props => [
        adId,
        userId,
        commentsUserId,
      ];
}
