import 'package:bloc/bloc.dart';

class CarDetailFuelCubit extends Cubit<String> {
  CarDetailFuelCubit() : super('Select');

  void setSelectedItem(String item) {
    emit(item);
  }
}
