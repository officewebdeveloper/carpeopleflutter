import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usescases/post_extend_payment_by_extend_id.dart';
import '../../domain/usescases/post_payment_by_swap_id.dart';

part 'payment_event.dart';
part 'payment_state.dart';

@injectable
class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  PaymentBloc(
    this.postPaymentBySwapId,
    this.postExtendPaymentByExtendId,
  ) : super(PaymentInitial()) {
    on<PostPaymentEvent>(
      (event, emit) async {
        emit(PaymentLoading());
        final failureOrList = await postPaymentBySwapId!
            .pay(event.swapId, event.transactionId, event.userId);
        emit(
          failureOrList.fold(
            (failure) => PaymentError(
              failure: failure,
              isCard: event.isCard,
            ),
            (result) => PaymentLoaded(
              payment: result,
              isCard: event.isCard,
            ),
          ),
        );
      },
    );

    on<PostExtendPaymentEvent>(
      (event, emit) async {
        emit(PaymentLoading());
        final failureOrList = await postExtendPaymentByExtendId!.pay(
          event.userId,
          event.extendId,
          event.transactionId,
        );
        emit(
          failureOrList.fold(
            (failure) => PaymentError(
              failure: failure,
              isCard: event.isCard,
            ),
            (result) => PaymentLoaded(
              payment: result,
              isCard: event.isCard,
            ),
          ),
        );
      },
    );
  }
  final PostPaymentBySwapId? postPaymentBySwapId;
  final PostExtendPaymentByExtendId? postExtendPaymentByExtendId;
}
