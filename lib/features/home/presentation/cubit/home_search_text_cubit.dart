import 'package:bloc/bloc.dart';

class HomeSearchTextCubit extends Cubit<String> {
  HomeSearchTextCubit() : super('');

  void setText(String text) {
    emit(text);
  }
}
