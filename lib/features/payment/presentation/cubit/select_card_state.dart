part of 'select_card_cubit.dart';

abstract class SelectCardState extends Equatable {
  const SelectCardState();

  @override
  List<Object> get props => [];
}

class SelectCardInitial extends SelectCardState {}

class SelectCardLoaded extends SelectCardState {
  final CreditCard card;

  const SelectCardLoaded(this.card);

  @override
  List<Object> get props => [card];
}
