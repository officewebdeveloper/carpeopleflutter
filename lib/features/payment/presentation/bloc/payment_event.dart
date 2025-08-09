part of 'payment_bloc.dart';

abstract class PaymentEvent extends Equatable {
  const PaymentEvent();

  @override
  List<Object?> get props => [];
}

class PostPaymentEvent extends PaymentEvent {
  final String? swapId;
  final String? transactionId;
  final String userId;
  final bool isCard;

  const PostPaymentEvent(
    this.swapId,
    this.transactionId,
    this.userId,
    this.isCard,
  );

  @override
  List<Object?> get props => [
        swapId,
        transactionId,
        userId,
        isCard,
      ];
}

class PostExtendPaymentEvent extends PaymentEvent {
  final BuildContext context;
  final String userId;
  final String? extendId;
  final String? transactionId;
  final bool isCard;

  const PostExtendPaymentEvent(
    this.context,
    this.userId,
    this.extendId,
    this.transactionId,
    this.isCard,
  );

  @override
  List<Object?> get props => [
        context,
        extendId,
        transactionId,
        userId,
        isCard,
      ];
}
