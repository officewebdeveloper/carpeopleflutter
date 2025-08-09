import 'package:bloc/bloc.dart';

class FilterCylindersCubit extends Cubit<String> {
  FilterCylindersCubit() : super('All');

  void setSelectedItem(String item) {
    emit(item);
  }
}
