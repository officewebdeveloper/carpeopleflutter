import 'package:bloc/bloc.dart';

class CarSortByCubit extends Cubit<CarSortBy> {
  CarSortByCubit() : super(CarSortBy.newlyAdded);

  void setSelectedItem(CarSortBy item) {
    emit(item);
  }
}

enum CarSortBy {
  newlyAdded,
  lowerPrice,
  higherPrice,
}
