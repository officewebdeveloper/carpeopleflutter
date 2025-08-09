import 'package:bloc/bloc.dart';

class NewCarStepCubit extends Cubit<int> {
  NewCarStepCubit() : super(1);

  void stepForward() {
    if (state < 6) {
      emit(state + 1);
    }
  }

  void stepBackward() {
    if (state > 1) {
      emit(state - 1);
    }
  }

  void setStep(int step) {
    emit(step);
  }
}
