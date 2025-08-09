import 'package:bloc/bloc.dart';

class ExtraTextCubit extends Cubit<String> {
  ExtraTextCubit() : super("");

  void setExtraText(String text) {
    emit(text);
  }
}

enum ExtraTextError {
  fieldCannotBeEmpty,
  textCannotBeMoreThan2000Letters,
}
