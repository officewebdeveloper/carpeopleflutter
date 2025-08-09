part of 'select_car_brand_bloc.dart';

abstract class SelectCarBrandState extends Equatable {
  const SelectCarBrandState();

  @override
  List<Object> get props => [];
}

class SelectCarBrandInitial extends SelectCarBrandState {}

class SelectCarBrandComplete extends SelectCarBrandState {
  final List<String?> carBrandItems;

  const SelectCarBrandComplete(this.carBrandItems);

  @override
  List<Object> get props => [carBrandItems];
}

class SelectCarModelComplete extends SelectCarBrandState {
  final List<String?> carModelItems;

  const SelectCarModelComplete(this.carModelItems);

  @override
  List<Object> get props => [carModelItems];
}
