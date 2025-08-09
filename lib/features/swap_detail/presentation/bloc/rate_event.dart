part of 'rate_bloc.dart';

abstract class RateEvent extends Equatable {
  const RateEvent();

  @override
  List<Object?> get props => [];
}

class PostRateEvent extends RateEvent {
  final String? receiverUserId;
  final String? scorerUserId;
  final String comment;
  final int score;
  final String? swapId;

  const PostRateEvent(
    this.receiverUserId,
    this.scorerUserId,
    this.comment,
    this.score,
    this.swapId,
  );

  @override
  List<Object?> get props => [
        receiverUserId,
        scorerUserId,
        score,
        swapId,
      ];
}
