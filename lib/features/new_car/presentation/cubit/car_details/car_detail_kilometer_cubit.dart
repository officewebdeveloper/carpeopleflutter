import 'package:bloc/bloc.dart';

class CarDetailKilometerCubit extends Cubit<String> {
  CarDetailKilometerCubit() : super('Select');

  void setSelectedItem(String item) {
    emit(item);
  }
}
