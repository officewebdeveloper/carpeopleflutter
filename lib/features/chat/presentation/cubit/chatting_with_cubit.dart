import 'package:bloc/bloc.dart';

class ChattingWithCubit extends Cubit<String?> {
  ChattingWithCubit() : super("");

  void chattingWith(String? userId) {
    emit(userId);
  }
}
