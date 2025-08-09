import 'package:bloc/bloc.dart';

class MediaPickerLocked extends Cubit<bool> {
  MediaPickerLocked() : super(false);

  void setLocked() {
    emit(true);
  }

  void setUnlocked() {
    emit(false);
  }
}
