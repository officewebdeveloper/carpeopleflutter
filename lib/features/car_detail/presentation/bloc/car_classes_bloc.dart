import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/car_class_list.dart';
import '../../domain/usescases/get_car_classes_list.dart';

part 'car_classes_event.dart';
part 'car_classes_state.dart';

@injectable
class CarClassesBloc extends Bloc<CarClassesEvent, CarClassesState> {
  CarClassesBloc(
    this.getCarClassesList,
  ) : super(CarClassesInitial()) {
    on<GetCarClassesEvent>((event, emit) async {
      emit(CarClassesLoading());
      final failureOrList = await getCarClassesList!.getCarClasses();
      emit(
        failureOrList.fold(
          (failure) => CarClassesError(
            failure: failure,
          ),
          (result) => CarClassesLoaded(carClasses: result),
        ),
      );
    });
  }

  final GetCarClassesList? getCarClassesList;
}
