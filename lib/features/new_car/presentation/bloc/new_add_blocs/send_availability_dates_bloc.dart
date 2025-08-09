import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failures.dart';
import '../../../domain/entities/step_check.dart';
import '../../../domain/usescases/post_send_availability_dates.dart';

part 'send_availability_dates_event.dart';
part 'send_availability_dates_state.dart';

@injectable
class SendAvailabilityDatesBloc
    extends Bloc<SendAvailabilityDatesEvent, SendAvailabilityDatesState> {
  SendAvailabilityDatesBloc(
    this.postSendAvailibilityDates,
  ) : super(SendAvailabilityDatesInitial()) {
    on<PostSendAvailabilityDatesEvent>(
      (event, emit) async {
        emit(SendAvailabilityDatesLoading());
        final failureOrList = await postSendAvailibilityDates!.getData(
          event.trackId,
          event.availabilityDates,
        );
        emit(
          failureOrList.fold(
            (failure) => SendAvailabilityDatesError(failure: failure),
            (stepCheckResult) =>
                SendAvailabilityDatesLoaded(stepCheck: stepCheckResult),
          ),
        );
      },
    );
  }

  final PostSendAvailibilityDates? postSendAvailibilityDates;
}
