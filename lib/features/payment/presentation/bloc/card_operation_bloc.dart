import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usescases/delete_card_by_id.dart';
import '../../domain/usescases/post_add_card_by_id.dart';
import '../../domain/usescases/put_update_card_by_id.dart';

part 'card_operation_event.dart';
part 'card_operation_state.dart';

@injectable
class CardOperationBloc extends Bloc<CardOperationEvent, CardOperationState> {
  CardOperationBloc(
    this.postAddCardById,
    this.putUpdateCardById,
    this.deleteCardById,
  ) : super(CardOperationInitial()) {
    on<PostAddCardEvent>(
      (event, emit) async {
        emit(CardOperationLoading());
        final failureOrList =
            await postAddCardById!.addCard(event.userId, event.requestData);
        emit(
          failureOrList.fold(
            (failure) => CardOperationError(failure: failure),
            (result) => CardOperationLoaded(
              result: result.cardNumber,
            ),
          ),
        );
      },
    );

    on<PutUpdateCardEvent>(
      (event, emit) async {
        emit(CardOperationLoading());
        final failureOrList = await putUpdateCardById!.updateCard(
          event.userId,
          event.cardId,
          event.requestData,
        );
        emit(
          failureOrList.fold(
            (failure) => CardOperationError(failure: failure),
            (result) => CardOperationLoaded(
              result: result.cardNumber,
            ),
          ),
        );
      },
    );

    on<DeleteCardEvent>(
      (event, emit) async {
        emit(CardOperationLoading());
        final failureOrList = await deleteCardById!.deleteCard(event.cardId);
        emit(
          failureOrList.fold(
            (failure) => CardOperationError(failure: failure),
            (result) => const CardOperationLoaded(
              result: 'OK',
            ),
          ),
        );
      },
    );
  }

  final PostAddCardById? postAddCardById;
  final PutUpdateCardById? putUpdateCardById;
  final DeleteCardById? deleteCardById;
}
