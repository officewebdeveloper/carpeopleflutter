part of 'payment_bloc.dart';

abstract class PaymentState extends Equatable {
  const PaymentState();

  @override
  List<Object> get props => [];
}

class PaymentInitial extends PaymentState {}

class PaymentLoading extends PaymentState {}

class PaymentLoaded extends PaymentState {
  final String payment;
  final bool isCard;

  const PaymentLoaded({
    required this.payment,
    required this.isCard,
  });

  @override
  List<Object> get props => [payment, isCard];
}

class PaymentError extends PaymentState {
  final Failure failure;
  final bool isCard;

  const PaymentError({
    required this.failure,
    required this.isCard,
  });

  @override
  List<Object> get props => [failure, isCard];
}

class ExtendPaymentLoaded extends PaymentState {
  final String payment;
  final bool isCard;

  const ExtendPaymentLoaded({
    required this.payment,
    required this.isCard,
  });

  @override
  List<Object> get props => [
        payment,
        isCard,
      ];
}

class ExtendPaymentError extends PaymentState {
  final Failure failure;
  final bool isCard;

  const ExtendPaymentError({
    required this.failure,
    required this.isCard,
  });

  @override
  List<Object> get props => [failure, isCard];
}
