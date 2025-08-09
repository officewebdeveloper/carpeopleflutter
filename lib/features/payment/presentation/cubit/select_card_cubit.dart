import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/credit_card.dart';

part 'select_card_state.dart';

class SelectCardCubit extends Cubit<SelectCardState> {
  SelectCardCubit() : super(SelectCardInitial());

  void selectCard(CreditCard card) {
    emit(SelectCardLoaded(card));
  }
}
