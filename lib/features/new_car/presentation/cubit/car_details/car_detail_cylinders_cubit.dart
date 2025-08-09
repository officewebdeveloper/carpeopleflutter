import 'package:bloc/bloc.dart';

class CarDetailCylindersCubit extends Cubit<String> {
  CarDetailCylindersCubit() : super('Select');

  void setSelectedItem(String item) {
    emit(item);
  }
}
