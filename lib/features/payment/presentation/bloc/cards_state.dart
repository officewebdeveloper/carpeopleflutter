part of 'cards_bloc.dart';

abstract class CardsState extends Equatable {
  const CardsState();

  @override
  List<Object> get props => [];
}

class CardsInitial extends CardsState {}

class CardsLoading extends CardsState {}

class CardsNextLoading extends CardsState {}

class CardsLoaded extends CardsState {
  final List<CreditCard> cards;

  const CardsLoaded({required this.cards});

  @override
  List<Object> get props => [cards];
}

class CardsError extends CardsState {
  final Failure failure;

  const CardsError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
