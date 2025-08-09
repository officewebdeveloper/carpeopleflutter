import 'package:bloc/bloc.dart';

class CarDetailSeatsCubit extends Cubit<String> {
  CarDetailSeatsCubit() : super('Select');

  void setSelectedItem(String item) {
    emit(item);
  }
}
