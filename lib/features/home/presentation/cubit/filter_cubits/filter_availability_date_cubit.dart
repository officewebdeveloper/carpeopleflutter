import 'package:bloc/bloc.dart';

class FilterAvailabilityDateCubit extends Cubit<String> {
  FilterAvailabilityDateCubit() : super('All');

  void setSelectedItem(String item) {
    emit(item);
  }
}
