part of 'send_swap_request_bloc.dart';

abstract class SendSwapRequestEvent extends Equatable {
  const SendSwapRequestEvent();

  @override
  List<Object?> get props => [];
}

class PostSendSwapRequestEvent extends SendSwapRequestEvent {
  final String userId;
  final Map<String, dynamic> swapReqData;

  const PostSendSwapRequestEvent(
    this.userId,
    this.swapReqData,
  );

  @override
  List<Object> get props => [
        userId,
        swapReqData,
      ];
}

class PostCalcSwapRequestEvent extends SendSwapRequestEvent {
  final String? senderAdId;
  final String? receiverAdId;
  final String from;
  final String to;

  const PostCalcSwapRequestEvent(
    this.senderAdId,
    this.receiverAdId,
    this.from,
    this.to,
  );

  @override
  List<Object?> get props => [
        senderAdId,
        receiverAdId,
        from,
        to,
      ];
}

class PostUpdateCarConditionEvent extends SendSwapRequestEvent {
  final String? adId;
  final Map<String, dynamic> upData;

  const PostUpdateCarConditionEvent(
    this.adId,
    this.upData,
  );

  @override
  List<Object?> get props => [
        adId,
        upData,
      ];
}
