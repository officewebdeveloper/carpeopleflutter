part of 'cards_bloc.dart';

abstract class CardsEvent extends Equatable {
  const CardsEvent();

  @override
  List<Object> get props => [];
}

class ResetCardsEvent extends CardsEvent {}

class GetCardsEvent extends CardsEvent {
  final String userId;

  const GetCardsEvent(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}

class GetNextCardsEvent extends CardsEvent {
  final String userId;

  const GetNextCardsEvent(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}
