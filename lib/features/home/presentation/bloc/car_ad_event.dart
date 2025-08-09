part of 'car_ad_bloc.dart';

abstract class CarAdEvent extends Equatable {
  const CarAdEvent();

  @override
  List<Object?> get props => [];
}

class GetCarAdEvent extends CarAdEvent {
  final String? trackId;
  final String? myAdId;
  final String userId;

  const GetCarAdEvent(
    this.trackId,
    this.myAdId,
    this.userId,
  );

  @override
  List<Object?> get props => [
        trackId,
        myAdId,
        userId,
      ];
}
