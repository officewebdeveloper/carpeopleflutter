import 'package:swappy/features/swap_detail/domain/util/swap_util.dart';

import '../../features/swap/domain/entities/swap_request.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

enum SwapStatus {
  newSwap,
  accepted,
  refused,
  pendingForSenderPay,
  pendingForReceiverPay,
  waitingForSwap,
  senderTookCar,
  receiverTookCar,
  swapping,
  senderTookCarBack,
  receiverTookCarBack,
  complete,
}

extension SwapRequestStatus on SwapRequest {
  SwapStatus get swapStatus => status!.toInt().getSwapStatus();
}

extension SwapStatusParsing on int {
  SwapStatus getSwapStatus() => _intToSwapStatus(this);
}

SwapStatus _intToSwapStatus(int index) {
  return SwapStatus.values.singleWhere((status) => status.index == index);
}

extension SwapStatusExtension on SwapStatus {
  String displayTitle(
    AppLocalizations? locale,
    bool isMe,
    SwapRequest request,
  ) {
    switch (this) {
      case SwapStatus.newSwap:
        return locale!.newStatus;
      case SwapStatus.accepted:
        return locale!.accepted;
      case SwapStatus.refused:
        return locale!.refused;
      case SwapStatus.pendingForSenderPay:
        return locale!.pendingForSenderPayment;
      case SwapStatus.pendingForReceiverPay:
        return locale!.pendingForReceiverPayment;
      case SwapStatus.waitingForSwap:
        return SwapUtil.getSwapDaysLeft(
          locale!,
          request,
        );
      case SwapStatus.senderTookCar:
        return isMe ? locale!.swapStarted : locale!.hostStartedSwapping;
      case SwapStatus.receiverTookCar:
        return isMe ? locale!.hostStartedSwapping : locale!.swapStarted;
      case SwapStatus.swapping:
        return locale!.swapping;
      case SwapStatus.senderTookCarBack:
        return isMe ? locale!.swapFinished : locale!.hostFinishedSwap;
      case SwapStatus.receiverTookCarBack:
        return isMe ? locale!.hostFinishedSwap : locale!.swapFinished;
      case SwapStatus.complete:
        return locale!.complete;
      default:
        return '';
    }
  }
}
