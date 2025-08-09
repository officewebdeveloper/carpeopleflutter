import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failures.dart';
import '../../../domain/entities/upload_ad_file.dart';
import '../../../domain/usescases/post_upload_ad_file_by_track_id.dart';

part 'upload_ad_file_event.dart';
part 'upload_ad_file_state.dart';

@injectable
class UploadAdFileBloc extends Bloc<UploadAdFileEvent, UploadAdFileState> {
  UploadAdFileBloc(
    this.postUploadAdFileByTrackId,
  ) : super(UploadAdFileInitial()) {
    on<PostUploadAdFileEvent>(
      (event, emit) async {
        emit(UploadAdFileLoading(fileCode: event.kind));
        final failureOrList = await postUploadAdFileByTrackId!.getData(
          event.trackId,
          event.file,
          event.kind,
        );
        emit(
          failureOrList.fold(
            (failure) => UploadAdFileError(
              fileCode: event.kind,
              failure: failure,
            ),
            (uploadAdFileResult) => UploadAdFileLoaded(
              uploadAdFile: uploadAdFileResult,
              fileCode: event.kind,
            ),
          ),
        );
      },
    );
  }

  final PostUploadAdFileByTrackId? postUploadAdFileByTrackId;
}
