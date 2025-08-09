import 'package:bloc/bloc.dart';

import '../../../data/models/year_model.dart';

class FilterYearCubit extends Cubit<YearModel> {
  FilterYearCubit()
      : super(
          YearModel(
            min: 1980,
            max: DateTime.now().year + 1,
          ),
        );

  void setYearMin(int min) {
    emit(state.copyWith(min: min));
  }

  void setYearMax(int max) {
    emit(state.copyWith(max: max));
  }

  void resetYear() {
    emit(
      YearModel(
        min: 1980,
        max: DateTime.now().year + 1,
      ),
    );
  }

  void resetYearMin() {
    emit(
      state.copyWith(
        min: 1980,
      ),
    );
  }

  void resetYearMax() {
    emit(
      state.copyWith(
        max: DateTime.now().year + 1,
      ),
    );
  }
}
