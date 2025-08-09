import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_zone_util.dart';
import '../../domain/entities/withdraw.dart';
import '../../domain/usescases/get_withdraws_by_user_id.dart';

part 'withdraws_event.dart';
part 'withdraws_state.dart';

@injectable
class WithdrawsBloc extends Bloc<WithdrawsEvent, WithdrawsState> {
  final String _direction = "DESC";
  final List<Withdraw> _withdraws = [];
  String get _lastWithdrawTime => _withdraws.isNotEmpty
      ? toServerTime(_withdraws.last.created?.toUtc())
      : "";
  int _lastPageLength = 0;

  List<Withdraw> get withdraws => _withdraws;
  bool get hasMore => _lastPageLength >= AppConsts.smallItemsPaginationSize;
  WithdrawsBloc(this.getWithdrawsByUserId) : super(WithdrawsInitial()) {
    on<GetWithdrawsEvent>(
      (event, emit) => _getWithdraws(event, emit),
    );

    on<GetNextWithdrawsEvent>(
      (event, emit) => _getNextWithdraws(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );
  }

  final GetWithdrawsByUserId? getWithdrawsByUserId;

  _getWithdraws(GetWithdrawsEvent event, Emitter<WithdrawsState> emit) async {
    emit(WithdrawsLoading());
    final failureOrList = await getWithdrawsByUserId!.getWithdraws(
      event.userId,
      _direction,
      null,
      AppConsts.smallItemsPaginationSize,
    );
    _withdraws.clear();
    _lastPageLength = 0;
    emit(
      failureOrList.fold(
        (failure) => WithdrawsError(failure: failure),
        (result) {
          _withdraws.addAll(result);
          _lastPageLength = result.length;
          return WithdrawsLoaded(withdraws: result);
        },
      ),
    );
  }

  _getNextWithdraws(
    GetNextWithdrawsEvent event,
    Emitter<WithdrawsState> emit,
  ) async {
    emit(WithdrawsNextLoading());
    final failureOrList = await getWithdrawsByUserId!.getWithdraws(
      event.userId,
      _direction,
      _lastWithdrawTime,
      AppConsts.smallItemsPaginationSize,
    );
    emit(
      failureOrList.fold(
        (failure) => WithdrawsError(failure: failure),
        (result) {
          _withdraws.addAll(result);
          _lastPageLength = result.length;
          return WithdrawsLoaded(withdraws: result);
        },
      ),
    );
  }
}
