import 'package:bloc/bloc.dart';

class TempFiltersCubit extends Cubit<Map<String, dynamic>> {
  TempFiltersCubit() : super({});

  void setFiltersList(Map<String, dynamic> filtersList) {
    emit(filtersList);
  }

  void removeItem(String key) {
    var filtersList = state;
    if (key == "minimumKilometer" || key == "maximumKilometer") {
      filtersList.remove("minimumKilometer");
      filtersList.remove("maximumKilometer");
      emit(filtersList);
    } else if (key == "minimumYear" || key == "maximumYear") {
      filtersList.remove("minimumYear");
      filtersList.remove("maximumYear");
      emit(filtersList);
    } else {
      filtersList.remove(key);
      emit(filtersList);
    }
  }
}
