import 'package:bloc/bloc.dart';

class DefaultCalculateCarCubit extends Cubit<Map<String, dynamic>> {
  DefaultCalculateCarCubit()
      : super({
          "index": 0,
          "id": "",
        });

  void setSelectedIndex(Map<String, dynamic> data) {
    emit({
      "index": data["index"],
      "id": data["id"],
    });
  }
}
