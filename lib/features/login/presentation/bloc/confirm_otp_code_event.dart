part of 'confirm_otp_code_bloc.dart';

abstract class ConfirmOtpCodeEvent extends Equatable {
  const ConfirmOtpCodeEvent();

  @override
  List<Object?> get props => [];
}

class PostConfirmOtpCodeEvent extends ConfirmOtpCodeEvent {
  final int otpCode;
  final String? phoneNumber;

  const PostConfirmOtpCodeEvent(
    this.otpCode,
    this.phoneNumber,
  );

  @override
  List<Object?> get props => [
        otpCode,
        phoneNumber,
      ];
}
