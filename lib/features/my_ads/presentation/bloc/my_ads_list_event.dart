part of 'my_ads_list_bloc.dart';

abstract class MyAdsListEvent extends Equatable {
  const MyAdsListEvent();

  @override
  List<Object?> get props => [];
}

class GetMyAdsListEvent extends MyAdsListEvent {
  final String? userId;

  const GetMyAdsListEvent(this.userId);

  @override
  List<Object?> get props => [userId];
}
