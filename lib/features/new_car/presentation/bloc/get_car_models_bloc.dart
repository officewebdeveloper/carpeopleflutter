import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/car_model.dart';
import '../../domain/usescases/get_car_models.dart';

part 'get_car_models_event.dart';
part 'get_car_models_state.dart';

@injectable
class GetCarModelsBloc extends Bloc<GetCarModelsEvent, GetCarModelsState> {
  GetCarModelsBloc(
    this.getCarModels,
  ) : super(GetCarModelsInitial()) {
    on<GetCarModelsListEvent>(
      (event, emit) async {
        emit(GetCarModelsLoading());
        final failureOrList = await getCarModels!.getData(event.id);
        emit(
          failureOrList.fold(
            (failure) => GetCarModelsError(failure: failure),
            (carModels) => GetCarModelsLoaded(carModels: carModels),
          ),
        );
      },
    );
  }

  final GetCarModels? getCarModels;
}
