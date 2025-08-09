import 'package:bloc/bloc.dart';

import '../../data/models/car_model_model.dart';
import '../../domain/entities/car_model.dart';

class SelectedCarModelCubit extends Cubit<CarModel> {
  SelectedCarModelCubit() : super(const CarModelModel());

  CarModel carModel = const CarModelModel();

  void setSelected(CarModel selected) {
    carModel = selected;
    emit(selected);
  }
}
