import 'package:bloc/bloc.dart';

class CarDetailYearCubit extends Cubit<String> {
  CarDetailYearCubit() : super('Select');

  void setSelectedItem(String item) {
    emit(item);
  }
}
