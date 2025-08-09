import 'package:bloc/bloc.dart';

class FilterItemsCubit extends Cubit<Map<String, dynamic>> {
  FilterItemsCubit() : super({});

  void setFiltersList(Map<String, dynamic> filtersList) {
    emit(filtersList);
  }

  void removeItem(String key) {
    // if (key == "earnFrom") {
    //   state.remove(key);
    //   state.remove("earnTo");
    //   emit(state);
    //   return;
    // }

    // if (key == "payFrom") {
    //   state.remove(key);
    //   state.remove("payTo");
    //   emit(state);
    //   return;
    // }

    if (key == "minimumKilometer") {
      state.remove(key);
      state.remove("maximumKilometer");
      emit(state);
      return;
    }

    if (key == "minimumYear") {
      state.remove(key);
      state.remove("maximumYear");
      emit(state);
      return;
    }
    state.remove(key);
    emit(state);
  }
}
