import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usescases/post_send_sms_code.dart';

part 'send_sms_code_event.dart';
part 'send_sms_code_state.dart';

@injectable
class SendSmsCodeBloc extends Bloc<SendSmsCodeEvent, SendSmsCodeState> {
  SendSmsCodeBloc(
    this.postSendSmsCode,
  ) : super(SendSmsCodeInitial()) {
    on<PostSendSmsCodeEvent>(
      (event, emit) async {
        emit(SendSmsCodeLoading());
        final failureOrList = await postSendSmsCode!.getData(event.phoneNumber);
        emit(
          failureOrList.fold(
            (failure) => SendSmsCodeError(failure: failure),
            (result) => SendSmsCodeLoaded(result: result),
          ),
        );
      },
    );
  }

  final PostSendSmsCode? postSendSmsCode;
}
