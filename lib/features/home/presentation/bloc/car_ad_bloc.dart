import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/car_ad.dart';
import '../../domain/usescases/get_ad_by_track_id.dart';

part 'car_ad_event.dart';
part 'car_ad_state.dart';

@injectable
class CarAdBloc extends Bloc<CarAdEvent, CarAdState> {
  CarAdBloc(
    this.getAdByTrackId,
  ) : super(CarAdInitial()) {
    on<GetCarAdEvent>(
      (event, emit) async {
        emit(CarAdLoading());
        final failureOrList = await getAdByTrackId!.getData(
          event.trackId,
          event.myAdId,
          event.userId,
        );
        emit(
          failureOrList.fold(
            (failure) => CarAdError(failure: failure),
            (carAdResult) => CarAdLoaded(carAd: carAdResult),
          ),
        );
      },
    );
  }

  final GetAdByTrackId? getAdByTrackId;
}
