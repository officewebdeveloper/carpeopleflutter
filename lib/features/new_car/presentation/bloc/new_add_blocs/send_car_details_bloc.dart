import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failures.dart';
import '../../../domain/entities/step_check.dart';
import '../../../domain/usescases/post_car_details.dart';

part 'send_car_details_event.dart';
part 'send_car_details_state.dart';

@injectable
class SendCarDetailsBloc
    extends Bloc<SendCarDetailsEvent, SendCarDetailsState> {
  SendCarDetailsBloc(
    this.postCarDetails,
  ) : super(SendCarDetailsInitial()) {
    on<PostSendCarDetailsEvent>(
      (event, emit) async {
        emit(SendCarDetailsLoading());
        final failureOrList = await postCarDetails!.getData(
          event.trackId,
          event.data,
        );
        emit(
          failureOrList.fold(
            (failure) => SendCarDetailsError(failure: failure),
            (stepCheckResult) =>
                SendCarDetailsLoaded(stepCheck: stepCheckResult),
          ),
        );
      },
    );
  }

  final PostCarDetails? postCarDetails;
}
