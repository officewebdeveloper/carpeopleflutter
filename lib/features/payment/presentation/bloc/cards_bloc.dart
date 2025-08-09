import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_zone_util.dart';
import '../../domain/entities/credit_card.dart';
import '../../domain/usescases/get_cards_by_user_id.dart';

part 'cards_event.dart';
part 'cards_state.dart';

@injectable
class CardsBloc extends Bloc<CardsEvent, CardsState> {
  final String _direction = "DESC";
  final List<CreditCard> _cards = [];
  String get _lastCardTime =>
      _cards.isNotEmpty ? toServerTime(_cards.last.created?.toUtc()) : "";
  int _lastPageLength = 0;

  List<CreditCard> get cards => _cards;
  bool get hasMore => _lastPageLength >= AppConsts.apiItemLimit;
  CardsBloc(this.getCardsByUserId) : super(CardsInitial()) {
    on<GetCardsEvent>(
      (event, emit) => _getCards(event, emit),
    );

    on<GetNextCardsEvent>(
      (event, emit) => _getNextCards(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );

    on<ResetCardsEvent>(
      (event, emit) => _resetCards(event, emit),
    );
  }
  final GetCardsByUserId? getCardsByUserId;

  _getCards(GetCardsEvent event, Emitter<CardsState> emit) async {
    emit(CardsLoading());
    final failureOrList = await getCardsByUserId!.getCards(
      event.userId,
      _direction,
      AppConsts.apiItemLimit,
      null,
    );
    _cards.clear();
    _lastPageLength = 0;
    emit(
      failureOrList.fold(
        (failure) => CardsError(failure: failure),
        (result) {
          _cards.addAll(result);
          _lastPageLength = result.length;
          return CardsLoaded(
            cards: result,
          );
        },
      ),
    );
  }

  _getNextCards(GetNextCardsEvent event, Emitter<CardsState> emit) async {
    emit(CardsNextLoading());
    final failureOrList = await getCardsByUserId!.getCards(
      event.userId,
      _direction,
      AppConsts.apiItemLimit,
      _lastCardTime,
    );
    emit(
      failureOrList.fold(
        (failure) => CardsError(failure: failure),
        (result) {
          _cards.addAll(result);
          _lastPageLength = result.length;
          return CardsLoaded(
            cards: result,
          );
        },
      ),
    );
  }

  _resetCards(event, emit) {
    emit(CardsInitial());
  }
}
