import 'package:equatable/equatable.dart';

import '../../../home/domain/entities/car_ad.dart';

class SwapDates extends Equatable {
  const SwapDates({
    required this.senderAdBusyDates,
    required this.receiverAdBusyDates,
  });

  final List<FromTo>? senderAdBusyDates;
  final List<FromTo>? receiverAdBusyDates;

  SwapDates copyWith({
    List<FromTo>? senderAdBusyDates,
    List<FromTo>? receiverAdBusyDates,
  }) =>
      SwapDates(
        senderAdBusyDates: senderAdBusyDates ?? this.senderAdBusyDates,
        receiverAdBusyDates: receiverAdBusyDates ?? this.receiverAdBusyDates,
      );

  @override
  List<Object?> get props => [
        senderAdBusyDates,
        receiverAdBusyDates,
      ];
}
