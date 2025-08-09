import 'package:bloc/bloc.dart';

class CarDetailColorCubit extends Cubit<String> {
  CarDetailColorCubit() : super('Select');

  void setSelectedItem(String item) {
    emit(item);
  }
}
