import 'package:bloc/bloc.dart';

class CarDetailTypeCubit extends Cubit<String> {
  CarDetailTypeCubit() : super('Select');

  void setSelectedItem(String item) {
    emit(item);
  }
}
