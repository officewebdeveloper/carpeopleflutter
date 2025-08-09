import 'package:bloc/bloc.dart';

class FilterCarTypeCubit extends Cubit<String> {
  FilterCarTypeCubit() : super('All');

  void setSelectedItem(String item) {
    emit(item);
  }
}
