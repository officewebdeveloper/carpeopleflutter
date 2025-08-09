import 'package:bloc/bloc.dart';

import '../../../data/models/kilometer_model.dart';

class FilterKilometerCubit extends Cubit<KilometerModel> {
  FilterKilometerCubit() : super(KilometerModel(min: 0, max: 300001));

  void setKilometerMin(int min) {
    emit(state.copyWith(min: min));
  }

  void setKilometerMax(int max) {
    emit(state.copyWith(max: max));
  }

  void resetKilometer() {
    emit(KilometerModel(min: 0, max: 300001));
  }

  void resetKMMin() {
    emit(
      state.copyWith(
        min: 0,
      ),
    );
  }

  void resetKMMax() {
    emit(
      state.copyWith(
        max: 300001,
      ),
    );
  }
}
