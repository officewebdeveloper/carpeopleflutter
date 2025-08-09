import 'package:bloc/bloc.dart';

import '../../data/models/car_conditions_model.dart';

class CarConditionCubit extends Cubit<CarConditionsModel> {
  CarConditionCubit()
      : super(const CarConditionsModel(
          carHasInsurance: true,
          datesAreFlexible: true,
          carWashed: false,
          fillTheTank: false,
        ));

  void setInsurance(bool carHasInsurance) {
    emit(state.copyWith(carHasInsurance: carHasInsurance));
  }

  void setFlexibleDates(bool datesAreFlexible) {
    emit(state.copyWith(datesAreFlexible: datesAreFlexible));
  }

  void setcarWashed(bool carWashed) {
    emit(state.copyWith(carWashed: carWashed));
  }

  void setfillTheTank(bool fillTheTank) {
    emit(state.copyWith(fillTheTank: fillTheTank));
  }

  void resetData() {
    emit(const CarConditionsModel(
      carHasInsurance: true,
      datesAreFlexible: true,
      carWashed: false,
      fillTheTank: false,
    ));
  }
}
