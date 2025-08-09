import 'package:bloc/bloc.dart';

class UpdateProfileCubit extends Cubit<bool> {
  UpdateProfileCubit() : super(false);

  void toggle() {
    emit(!state);
  }
}
