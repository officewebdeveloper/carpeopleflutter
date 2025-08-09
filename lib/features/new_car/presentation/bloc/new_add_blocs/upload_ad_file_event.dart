part of 'upload_ad_file_bloc.dart';

abstract class UploadAdFileEvent extends Equatable {
  const UploadAdFileEvent();

  @override
  List<Object?> get props => [];
}

class PostUploadAdFileEvent extends UploadAdFileEvent {
  final Uint8List? file;
  final int kind;
  final String trackId;

  const PostUploadAdFileEvent(
    this.file,
    this.kind,
    this.trackId,
  );

  @override
  List<Object?> get props => [
        file,
        kind,
        trackId,
      ];
}
