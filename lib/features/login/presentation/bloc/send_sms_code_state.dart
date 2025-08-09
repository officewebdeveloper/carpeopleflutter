part of 'send_sms_code_bloc.dart';

abstract class SendSmsCodeState extends Equatable {
  const SendSmsCodeState();

  @override
  List<Object> get props => [];
}

class SendSmsCodeInitial extends SendSmsCodeState {}

class SendSmsCodeLoading extends SendSmsCodeState {}

class SendSmsCodeLoaded extends SendSmsCodeState {
  final String? result;

  const SendSmsCodeLoaded({required this.result});

  @override
  List<Object> get props => [
        result!,
      ];
}

class SendSmsCodeError extends SendSmsCodeState {
  final Failure failure;

  const SendSmsCodeError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
