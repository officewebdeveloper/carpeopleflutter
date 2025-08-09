import 'package:bloc/bloc.dart';

class CarDetailInteriorColorCubit extends Cubit<String> {
  CarDetailInteriorColorCubit() : super('Select');

  void setSelectedItem(String item) {
    emit(item);
  }
}
