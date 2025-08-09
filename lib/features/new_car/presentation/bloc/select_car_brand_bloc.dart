import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'select_car_brand_event.dart';
part 'select_car_brand_state.dart';

class SelectCarBrandBloc
    extends Bloc<SelectCarBrandEvent, SelectCarBrandState> {
  SelectCarBrandBloc() : super(SelectCarBrandInitial()) {
    on<SearchCarBrandEvent>(
      (event, emit) async {
        if (event.query.isEmpty) {
          emit(SelectCarBrandComplete(event.brandsList));
        } else {
          final List<String?> foundList = [];
          for (var element in event.brandsList) {
            if (element!
                .toLowerCase()
                .startsWith(event.query.toLowerCase().trim())) {
              foundList.add(element);
            }
          }
          emit(SelectCarBrandComplete(foundList));
        }
      },
    );

    on<SearchCarModelEvent>(
      (event, emit) async {
        if (event.query.isEmpty) {
          emit(SelectCarModelComplete(event.modelsList));
        } else {
          final List<String?> foundList = [];
          for (var element in event.modelsList) {
            if (element!
                .toLowerCase()
                .startsWith(event.query.toLowerCase().trim())) {
              foundList.add(element);
            }
          }
          emit(SelectCarModelComplete(foundList));
        }
      },
    );
  }

  String? brandSelectedItem;
  String? modelSelectedItem;
}
