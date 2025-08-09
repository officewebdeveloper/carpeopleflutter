import 'package:bloc/bloc.dart';

class HomeSearchCubit extends Cubit<bool> {
  HomeSearchCubit() : super(false);

  void setTrue() {
    emit(true);
  }

  void setFalse() {
    emit(false);
  }
}
