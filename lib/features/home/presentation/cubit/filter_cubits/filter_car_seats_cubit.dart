import 'package:bloc/bloc.dart';

class FilterCarSeatsCubit extends Cubit<String> {
  FilterCarSeatsCubit() : super('All');

  void setSelectedItem(String item) {
    emit(item);
  }
}
