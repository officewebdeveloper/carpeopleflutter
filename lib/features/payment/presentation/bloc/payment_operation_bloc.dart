import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../profile/domain/entities/er_transaction.dart';
import '../../domain/usescases/post_create_extend_payment_by_id.dart';
import '../../domain/usescases/post_create_payment_by_id.dart';

part 'payment_operation_event.dart';
part 'payment_operation_state.dart';

@injectable
class PaymentOperationBloc
    extends Bloc<PaymentOperationEvent, PaymentOperationState> {
  PaymentOperationBloc(
    this.postCreateTransactionById,
    this.postCreateExtendPaymentById,
  ) : super(PaymentOperationInitial()) {
    on<PostCreatePaymentEvent>(
      (event, emit) async {
        emit(PaymentOperationLoading());
        final failureOrList = await postCreateTransactionById!.createPayment(
          event.userId,
          event.swapId,
        );
        emit(
          failureOrList.fold(
            (failure) => CreatePaymentError(
              failure: failure,
              isCard: event.isCard,
            ),
            (result) => CreatePaymentLoaded(
              transaction: result,
              isCard: event.isCard,
            ),
          ),
        );
      },
    );

    on<PostCreateExtendPaymentEvent>(
      (event, emit) async {
        emit(PaymentOperationLoading());
        final failureOrList = await postCreateExtendPaymentById!.createPayment(
          event.userId,
          event.extendId,
        );
        emit(
          failureOrList.fold(
            (failure) => CreateExtendPaymentError(
              failure: failure,
              isCard: event.isCard,
            ),
            (result) => CreateExtendPaymentLoaded(
              transaction: result,
              isCard: event.isCard,
            ),
          ),
        );
      },
    );
  }

  final PostCreatePaymentById? postCreateTransactionById;
  final PostCreateExtendPaymentById? postCreateExtendPaymentById;
}
