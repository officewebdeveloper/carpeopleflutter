import 'package:bloc/bloc.dart';

class CarPhotoIndexCubit extends Cubit<int> {
  CarPhotoIndexCubit() : super(0);

  void changeIndex(int index) {
    emit(index);
  }
}
