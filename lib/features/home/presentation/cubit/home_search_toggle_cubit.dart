import 'package:bloc/bloc.dart';

class HomeSearchToggleCubit extends Cubit<bool> {
  HomeSearchToggleCubit() : super(false);

  void toggle() {
    emit(!state);
  }
}
