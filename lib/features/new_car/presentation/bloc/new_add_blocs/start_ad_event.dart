part of 'start_ad_bloc.dart';

abstract class StartAdEvent extends Equatable {
  const StartAdEvent();

  @override
  List<Object> get props => [];
}

class GetStartAdEvent extends StartAdEvent {
  final String userId;
  final int source;

  const GetStartAdEvent(
    this.userId,
    this.source,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}
