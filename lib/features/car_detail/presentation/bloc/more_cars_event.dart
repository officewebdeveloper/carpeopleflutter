part of 'more_cars_bloc.dart';

abstract class MoreCarsEvent extends Equatable {
  const MoreCarsEvent();

  @override
  List<Object?> get props => [];
}

class GetMoreCarsEvent extends MoreCarsEvent {
  final String? adId;
  final String userId;
  final int type;

  const GetMoreCarsEvent(
    this.adId,
    this.userId,
    this.type,
  );

  @override
  List<Object?> get props => [
        adId,
        userId,
        type,
      ];
}
