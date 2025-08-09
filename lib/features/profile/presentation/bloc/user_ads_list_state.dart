part of 'user_ads_list_bloc.dart';

abstract class UserAdsListState extends Equatable {
  const UserAdsListState();

  @override
  List<Object?> get props => [];
}

class UserAdsListInitial extends UserAdsListState {}

class UserAdsListLoading extends UserAdsListState {}

class UserAdsListLoaded extends UserAdsListState {
  final List<CarAd>? myAdsList;
  final List<Comment> comments;

  const UserAdsListLoaded({
    required this.myAdsList,
    required this.comments,
  });

  @override
  List<Object?> get props => [
        myAdsList,
        comments,
      ];
}

class UserAdsListError extends UserAdsListState {
  final Failure? failure;

  const UserAdsListError({
    required this.failure,
  });

  @override
  List<Object?> get props => [failure];
}
