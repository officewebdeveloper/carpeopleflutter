import 'package:bloc/bloc.dart';

import '../../data/models/otp_model.dart';

class PhoneNumberCubit extends Cubit<OtpModel> {
  PhoneNumberCubit()
      : super(const OtpModel(
          phoneNumber: null,
          verificationId: null,
        ));

  void setNumber(OtpModel otp) {
    emit(otp);
  }
}
