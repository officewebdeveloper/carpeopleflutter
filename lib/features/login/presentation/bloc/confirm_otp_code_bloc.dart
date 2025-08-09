import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/phone_confirm.dart';
import '../../domain/usescases/post_confirm_otp_code.dart';

part 'confirm_otp_code_event.dart';
part 'confirm_otp_code_state.dart';

@injectable
class ConfirmOtpCodeBloc
    extends Bloc<ConfirmOtpCodeEvent, ConfirmOtpCodeState> {
  ConfirmOtpCodeBloc(
    this.postConfirmOtpCode,
  ) : super(ConfirmOtpCodeInitial()) {
    on<PostConfirmOtpCodeEvent>(
      (event, emit) async {
        emit(ConfirmOtpCodeLoading());
        final failureOrList = await postConfirmOtpCode!.getData(
          event.otpCode,
          event.phoneNumber,
        );
        emit(
          failureOrList.fold(
            (failure) => ConfirmOtpCodeError(
              failure: failure,
            ),
            (phoneConfirm) => ConfirmOtpCodeLoaded(phoneConfirm: phoneConfirm),
          ),
        );
      },
    );
  }

  final PostConfirmOtpCode? postConfirmOtpCode;
}
