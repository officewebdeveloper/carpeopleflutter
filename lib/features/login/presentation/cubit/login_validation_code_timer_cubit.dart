import 'package:bloc/bloc.dart';

class LoginValidationCodeTimerCubit extends Cubit<bool> {
  LoginValidationCodeTimerCubit() : super(false);

  void resetTimer() {
    emit(!state);
  }
}
