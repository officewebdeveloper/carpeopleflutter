part of 'payment_operation_bloc.dart';

abstract class PaymentOperationState extends Equatable {
  const PaymentOperationState();

  @override
  List<Object> get props => [];
}

class PaymentOperationInitial extends PaymentOperationState {}

class PaymentOperationLoading extends PaymentOperationState {}

class CreatePaymentLoaded extends PaymentOperationState {
  final ErTransaction transaction;
  final bool isCard;

  const CreatePaymentLoaded({
    required this.transaction,
    required this.isCard,
  });

  @override
  List<Object> get props => [
        transaction,
        isCard,
      ];
}

class CreateExtendPaymentLoaded extends PaymentOperationState {
  final ErTransaction transaction;
  final bool isCard;

  const CreateExtendPaymentLoaded({
    required this.transaction,
    required this.isCard,
  });

  @override
  List<Object> get props => [
        transaction,
        isCard,
      ];
}

class CreatePaymentError extends PaymentOperationState {
  final Failure failure;
  final bool isCard;

  const CreatePaymentError({
    required this.failure,
    required this.isCard,
  });

  @override
  List<Object> get props => [
        failure,
        isCard,
      ];
}

class CreateExtendPaymentError extends PaymentOperationState {
  final Failure failure;
  final bool isCard;

  const CreateExtendPaymentError({
    required this.failure,
    required this.isCard,
  });

  @override
  List<Object> get props => [
        failure,
        isCard,
      ];
}
