import 'package:bloc/bloc.dart';

class FilterCarColorCubit extends Cubit<String> {
  FilterCarColorCubit() : super('All');

  void setSelectedItem(String item) {
    emit(item);
  }
}
