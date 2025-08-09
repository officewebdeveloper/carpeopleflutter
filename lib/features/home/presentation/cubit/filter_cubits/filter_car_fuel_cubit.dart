import 'package:bloc/bloc.dart';

class FilterCarFuelCubit extends Cubit<String> {
  FilterCarFuelCubit() : super('All');

  void setSelectedItem(String item) {
    emit(item);
  }
}
