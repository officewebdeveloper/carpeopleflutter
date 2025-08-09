part of 'send_sms_code_bloc.dart';

abstract class SendSmsCodeEvent extends Equatable {
  const SendSmsCodeEvent();

  @override
  List<Object?> get props => [];
}

class PostSendSmsCodeEvent extends SendSmsCodeEvent {
  final String? phoneNumber;

  const PostSendSmsCodeEvent(this.phoneNumber);

  @override
  List<Object?> get props => [phoneNumber];
}
