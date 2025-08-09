part of 'delete_file_bloc.dart';

abstract class DeleteFileEvent extends Equatable {
  const DeleteFileEvent();

  @override
  List<Object> get props => [];
}

class SendDeleteFileEvent extends DeleteFileEvent {
  final int kind;
  final String trackId;

  const SendDeleteFileEvent(
    this.kind,
    this.trackId,
  );

  @override
  List<Object> get props => [
        kind,
        trackId,
      ];
}
