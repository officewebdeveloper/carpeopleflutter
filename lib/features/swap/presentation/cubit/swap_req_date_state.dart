part of 'swap_req_date_cubit.dart';

abstract class SwapReqDateState extends Equatable {
  const SwapReqDateState();

  @override
  List<Object> get props => [];
}

class SwapReqDateInitial extends SwapReqDateState {}

class SwapReqDateLoaded extends SwapReqDateState {
  final DateTime date;

  const SwapReqDateLoaded(this.date);

  @override
  List<Object> get props => [date];
}

class SwapReqDatesLoaded extends SwapReqDateState {
  final Map<String, DateTime> dates;

  const SwapReqDatesLoaded(this.dates);

  @override
  List<Object> get props => [dates];
}

class SwapReqDateError extends SwapReqDateState {
  final SwapReqDateTimeError pickDateError;

  const SwapReqDateError(this.pickDateError);

  @override
  List<Object> get props => [pickDateError];
}
