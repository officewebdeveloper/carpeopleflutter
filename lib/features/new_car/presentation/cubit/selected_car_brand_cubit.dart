import 'package:bloc/bloc.dart';

import '../../data/models/car_brand_model.dart';
import '../../domain/entities/car_brand.dart';

class SelectedCarBrandCubit extends Cubit<CarBrand> {
  SelectedCarBrandCubit() : super(const CarBrand());

  CarBrand carBrand = const CarBrandModel();

  void setSelected(CarBrand selected) {
    carBrand = selected;
    emit(selected);
  }

  String? getCarBrandId() {
    return carBrand.id;
  }
}
