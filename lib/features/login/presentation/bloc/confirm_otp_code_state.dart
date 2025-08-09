part of 'confirm_otp_code_bloc.dart';

abstract class ConfirmOtpCodeState extends Equatable {
  const ConfirmOtpCodeState();

  @override
  List<Object> get props => [];
}

class ConfirmOtpCodeInitial extends ConfirmOtpCodeState {}

class ConfirmOtpCodeLoading extends ConfirmOtpCodeState {}

class ConfirmOtpCodeLoaded extends ConfirmOtpCodeState {
  final PhoneConfirm phoneConfirm;

  const ConfirmOtpCodeLoaded({required this.phoneConfirm});

  @override
  List<Object> get props => [phoneConfirm];
}

class ConfirmOtpCodeError extends ConfirmOtpCodeState {
  final Failure failure;

  const ConfirmOtpCodeError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
