import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usescases/create_withdraw_request_by_id.dart';
import '../../domain/usescases/delete_withdraw_request_by_id.dart';

part 'withdraw_operation_event.dart';
part 'withdraw_operation_state.dart';

@injectable
class WithdrawOperationBloc
    extends Bloc<WithdrawOperationEvent, WithdrawOperationState> {
  WithdrawOperationBloc(
    this.createWithdrawRequestById,
    this.deleteWithdrawRequestById,
  ) : super(WithdrawOperationInitial()) {
    on<PostAddWithdrawEvent>(
      (event, emit) async {
        emit(WithdrawOperationLoading());
        final failureOrList = await createWithdrawRequestById!
            .createWithdrawRequest(
                event.userId, event.creditCardId, event.amount);
        emit(
          failureOrList.fold(
            (failure) => CreateWithdrawError(failure: failure),
            (result) => CreateWithdrawLoaded(
              result: result,
            ),
          ),
        );
      },
    );

    on<DeleteWithdrawEvent>(
      (event, emit) async {
        emit(WithdrawOperationLoading());
        final failureOrList =
            await deleteWithdrawRequestById!.deleteWithdraw(event.withdrawId);
        emit(
          failureOrList.fold(
            (failure) => DeleteWithdrawError(failure: failure),
            (result) => DeleteWithdrawLoaded(
              result: result,
            ),
          ),
        );
      },
    );
  }

  final CreateWithdrawRequestById? createWithdrawRequestById;
  final DeleteWithdrawRequestById? deleteWithdrawRequestById;
}
