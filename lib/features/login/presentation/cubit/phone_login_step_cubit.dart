import 'package:bloc/bloc.dart';

// ignore: must_be_immutable
class PhoneLoginStepCubit extends Cubit<int> {
  PhoneLoginStepCubit() : super(1);

  void setStep(int step) {
    emit(step);
  }
}
