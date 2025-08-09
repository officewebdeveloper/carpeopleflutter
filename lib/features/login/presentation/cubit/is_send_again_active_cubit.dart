import 'package:bloc/bloc.dart';

class IsSendAgainActiveCubit extends Cubit<bool> {
  IsSendAgainActiveCubit() : super(false);

  void activate() {
    emit(true);
  }

  void deactivate() {
    emit(false);
  }
}
