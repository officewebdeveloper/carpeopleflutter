part of 'my_ads_bloc.dart';

abstract class MyAdsEvent extends Equatable {
  const MyAdsEvent();

  @override
  List<Object?> get props => [];
}

class GetMyAdsEvent extends MyAdsEvent {
  final String? userId;

  const GetMyAdsEvent(this.userId);

  @override
  List<Object?> get props => [userId];
}
