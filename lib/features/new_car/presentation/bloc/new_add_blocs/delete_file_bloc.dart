import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failures.dart';
import '../../../domain/entities/step_check.dart';
import '../../../domain/usescases/delete_file_by_track_id.dart';

part 'delete_file_event.dart';
part 'delete_file_state.dart';

@injectable
class DeleteFileBloc extends Bloc<DeleteFileEvent, DeleteFileState> {
  DeleteFileBloc(
    this.deleteFileByTrackId,
  ) : super(DeleteFileInitial()) {
    on<SendDeleteFileEvent>(
      (event, emit) async {
        emit(DeleteFileLoading(fileCode: event.kind));
        final failureOrList = await deleteFileByTrackId!.getData(
          event.trackId,
          event.kind,
        );
        emit(
          failureOrList.fold(
            (failure) => DeleteFileError(
              fileCode: event.kind,
              failure: failure,
            ),
            (stepCheckResult) => DeleteFileLoaded(
              stepCheck: stepCheckResult,
              fileCode: event.kind,
            ),
          ),
        );
      },
    );
  }

  final DeleteFileByTrackId? deleteFileByTrackId;
}
