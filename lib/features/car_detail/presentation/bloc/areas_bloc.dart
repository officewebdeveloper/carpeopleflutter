import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../injectable.dart';
import '../../../new_car/data/models/area_list.dart';
import '../../domain/usescases/get_areas.dart';

part 'areas_event.dart';
part 'areas_state.dart';

class AreasBloc extends Bloc<AreasEvent, AreasState> {
  AreasBloc() : super(AreasInitial()) {
    on<GetAreasEvent>((event, emit) async {
      emit(AreasLoading());
      final failureOrList = await getAreas.getAreas();
      emit(
        failureOrList.fold(
          (failure) => AreasError(failure: failure),
          (result) => AreasLoaded(areas: result),
        ),
      );
    });
  }

  final GetAreas getAreas = getIt.get<GetAreas>();
}
