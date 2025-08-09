import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failures.dart';
import '../../../domain/entities/step_check.dart';
import '../../../domain/usescases/post_swap_details.dart';

part 'send_swap_details_event.dart';
part 'send_swap_details_state.dart';

@injectable
class SendSwapDetailsBloc
    extends Bloc<SendSwapDetailsEvent, SendSwapDetailsState> {
  SendSwapDetailsBloc(
    this.postSwapDetails,
  ) : super(SendSwapDetailsInitial()) {
    on<PostSendSwapDetailsEvent>(
      (event, emit) async {
        emit(SendSwapDetailsLoading());
        final failureOrList = await postSwapDetails!.getData(
          event.trackId,
          event.swapDetails,
        );
        emit(
          failureOrList.fold(
            (failure) => SendSwapDetailsError(failure: failure),
            (stepCheckResult) =>
                SendSwapDetailsLoaded(stepCheck: stepCheckResult),
          ),
        );
      },
    );
  }

  final PostSwapDetails? postSwapDetails;
}
