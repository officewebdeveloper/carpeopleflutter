import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failures.dart';
import '../../../domain/entities/step_check.dart';
import '../../../domain/usescases/get_check_files_by_track_id.dart';

part 'check_files_event.dart';
part 'check_files_state.dart';

@injectable
class CheckFilesBloc extends Bloc<CheckFilesEvent, CheckFilesState> {
  CheckFilesBloc(
    this.getCheckFilesByTrackId,
  ) : super(CheckFilesInitial()) {
    on<GetCheckFilesEvent>(
      (event, emit) async {
        emit(CheckFilesLoading());
        final failureOrList =
            await getCheckFilesByTrackId!.getData(event.trackId);
        emit(
          failureOrList.fold(
            (failure) => CheckFilesError(failure: failure),
            (stepCheckResult) => CheckFilesLoaded(stepCheck: stepCheckResult),
          ),
        );
      },
    );
  }

  final GetCheckFilesByTrackId? getCheckFilesByTrackId;
}
