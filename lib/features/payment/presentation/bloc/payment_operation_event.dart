part of 'payment_operation_bloc.dart';

abstract class PaymentOperationEvent extends Equatable {
  const PaymentOperationEvent();

  @override
  List<Object?> get props => [];
}

class PostCreatePaymentEvent extends PaymentOperationEvent {
  final String userId;
  final String? swapId;
  final bool isCard;

  const PostCreatePaymentEvent(
    this.userId,
    this.swapId,
    this.isCard,
  );

  @override
  List<Object?> get props => [
        userId,
        swapId,
        isCard,
      ];
}

class PostCreateExtendPaymentEvent extends PaymentOperationEvent {
  final String userId;
  final String? extendId;
  final bool isCard;

  const PostCreateExtendPaymentEvent(
    this.userId,
    this.extendId,
    this.isCard,
  );

  @override
  List<Object?> get props => [
        userId,
        extendId,
        isCard,
      ];
}
