part of 'delete_file_bloc.dart';

abstract class DeleteFileState extends Equatable {
  const DeleteFileState();

  @override
  List<Object> get props => [];
}

class DeleteFileInitial extends DeleteFileState {}

class DeleteFileLoading extends DeleteFileState {
  final int fileCode;

  const DeleteFileLoading({
    required this.fileCode,
  });

  @override
  List<Object> get props => [fileCode];
}

class DeleteFileLoaded extends DeleteFileState {
  final StepCheck stepCheck;
  final int fileCode;

  const DeleteFileLoaded({
    required this.stepCheck,
    required this.fileCode,
  });

  @override
  List<Object> get props => [
        stepCheck,
        fileCode,
      ];
}

class DeleteFileError extends DeleteFileState {
  final Failure failure;
  final int fileCode;

  const DeleteFileError({
    required this.failure,
    required this.fileCode,
  });

  @override
  List<Object> get props => [
        failure,
        fileCode,
      ];
}
