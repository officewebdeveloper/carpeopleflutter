import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usescases/delete_cancel_swap_location_request.dart';
import '../../domain/usescases/post_change_location_request.dart';
import '../../domain/usescases/post_confirm_change_location_request.dart';

part 'location_operation_event.dart';
part 'location_operation_state.dart';

@injectable
class LocationOperationBloc
    extends Bloc<LocationOperationEvent, LocationOperationState> {
  LocationOperationBloc(
    this.postChangeLocationRequest,
    this.postConfirmChangeLocationRequest,
    this.deleteCancelChangeLocationRequest,
  ) : super(LocationOperationInitial()) {
    on<PostChangeLocationEvent>(
      (event, emit) async {
        emit(LocationOperationLoading());
        final failureOrList = await postChangeLocationRequest!.sendRequest(
          event.userId,
          event.requestData,
        );
        emit(
          failureOrList.fold(
            (failure) => LocationOperationError(
              failure: failure,
            ),
            (locationOperationResult) => ChangeLocationLoaded(
                locationOperation: locationOperationResult),
          ),
        );
      },
    );

    on<PostConfirmChangeLocationEvent>(
      (event, emit) async {
        emit(LocationOperationLoading());
        final failureOrList =
            await postConfirmChangeLocationRequest!.sendRequest(
          event.confirmation,
          event.swapLocationId,
        );
        emit(
          failureOrList.fold(
            (failure) => LocationOperationError(
              failure: failure,
            ),
            (result) => ConfirmChangeLocationLoaded(
              isConfirmed: event.confirmation,
              fullName: event.fullName,
            ),
          ),
        );
      },
    );

    on<DeleteCancelChangeLocationEvent>(
      (event, emit) async {
        emit(LocationOperationLoading());
        final failureOrList =
            await deleteCancelChangeLocationRequest!.sendRequest(
          event.swapLocationId,
        );
        emit(
          failureOrList.fold(
            (failure) => LocationOperationError(
              failure: failure,
            ),
            (cancelChangeLocationResult) => CancelChangeLocationLoaded(
              fullName: event.fullName,
            ),
          ),
        );
      },
    );
  }

  final PostChangeLocationRequest? postChangeLocationRequest;
  final PostConfirmChangeLocationRequest? postConfirmChangeLocationRequest;
  final DeleteCancelChangeLocationRequest? deleteCancelChangeLocationRequest;
}
