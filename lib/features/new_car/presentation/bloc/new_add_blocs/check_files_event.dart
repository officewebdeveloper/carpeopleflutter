part of 'check_files_bloc.dart';

abstract class CheckFilesEvent extends Equatable {
  const CheckFilesEvent();

  @override
  List<Object> get props => [];
}

class GetCheckFilesEvent extends CheckFilesEvent {
  final String trackId;

  const GetCheckFilesEvent(
    this.trackId,
  );

  @override
  List<Object> get props => [
        trackId,
      ];
}
