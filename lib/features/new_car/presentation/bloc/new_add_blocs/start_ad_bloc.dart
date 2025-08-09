import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failures.dart';
import '../../../domain/entities/start_ad.dart';
import '../../../domain/usescases/get_start_ad_by_uid.dart';

part 'start_ad_event.dart';
part 'start_ad_state.dart';

@injectable
class StartAdBloc extends Bloc<StartAdEvent, StartAdState> {
  StartAdBloc(
    this.getStartAdByUid,
  ) : super(StartAdInitial()) {
    on<GetStartAdEvent>(
      (event, emit) async {
        emit(StartAdLoading());
        final failureOrList = await getStartAdByUid!.getData(event.userId);
        emit(
          failureOrList.fold(
            (failure) => StartAdError(
              failure: failure,
              source: event.source,
            ),
            (startAdResult) =>
                StartAdLoaded(startAd: startAdResult, source: event.source),
          ),
        );
      },
    );
  }

  final GetStartAdByUid? getStartAdByUid;
}
