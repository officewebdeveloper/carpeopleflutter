part of 'swap_dates_bloc.dart';

abstract class SwapDatesEvent extends Equatable {
  const SwapDatesEvent();

  @override
  List<Object?> get props => [];
}

class GetSwapDatesEvent extends SwapDatesEvent {
  final String? senderAdId;
  final String? receiverAdId;

  const GetSwapDatesEvent(
    this.senderAdId,
    this.receiverAdId,
  );

  @override
  List<Object?> get props => [
        senderAdId,
        receiverAdId,
      ];
}
