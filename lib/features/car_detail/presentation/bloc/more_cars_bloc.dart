import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/usescases/get_more_cars_by_id.dart';

part 'more_cars_event.dart';
part 'more_cars_state.dart';

@injectable
class MoreCarsBloc extends Bloc<MoreCarsEvent, MoreCarsState> {
  MoreCarsBloc(
    this.getMoreCarsById,
  ) : super(MoreCarsInitial()) {
    on<GetMoreCarsEvent>(
      (event, emit) async {
        emit(MoreCarsLoading());
        final failureOrList = await getMoreCarsById!.getMoreCars(
          event.userId,
          event.adId,
          event.type,
        );
        emit(
          failureOrList.fold(
            (failure) => MoreCarsError(failure: failure),
            (result) => MoreCarsLoaded(moreCars: result),
          ),
        );
      },
    );
  }

  final GetMoreCarsById? getMoreCarsById;
}
