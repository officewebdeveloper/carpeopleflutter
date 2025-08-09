import '../../features/swap/domain/entities/swap_request.dart';

enum ExtendStatus {
  isNew,
  accepted,
  refused,
  waitingForSenderPay,
  waitingForReceiverPay,
  canceled,
  completed,
}

extension ExtendRequestStatus on SwapExtendTime {
  ExtendStatus get extendStatus => status!.toInt().getExtendStatus();
}

extension ExtendRequestStatusBool on ExtendStatus {
  bool get isExtendNew => this == ExtendStatus.isNew;
  bool get isAccepted => this == ExtendStatus.accepted;
  bool get isRefused => this == ExtendStatus.refused;
  bool get isWaitingForSenderPay => this == ExtendStatus.waitingForSenderPay;
  bool get isWaitingForReceiverPay =>
      this == ExtendStatus.waitingForReceiverPay;
  bool get isCancelled => this == ExtendStatus.canceled;
  bool get isCompleted => this == ExtendStatus.completed;
}

extension SwapStatusParsing on int {
  ExtendStatus getExtendStatus() => _intToSwapStatus(this);
}

ExtendStatus _intToSwapStatus(int index) {
  return ExtendStatus.values.singleWhere((status) => status.index == index);
}
