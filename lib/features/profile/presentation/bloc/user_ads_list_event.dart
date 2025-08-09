part of 'user_ads_list_bloc.dart';

abstract class UserAdsListEvent extends Equatable {
  const UserAdsListEvent();

  @override
  List<Object?> get props => [];
}

class GetUserAdsListEvent extends UserAdsListEvent {
  final String? userId;
  final String adId;

  const GetUserAdsListEvent(
    this.userId,
    this.adId,
  );

  @override
  List<Object?> get props => [
        userId,
        adId,
      ];
}
