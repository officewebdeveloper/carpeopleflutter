part of 'upload_ad_file_bloc.dart';

abstract class UploadAdFileState extends Equatable {
  const UploadAdFileState();

  @override
  List<Object> get props => [];
}

class UploadAdFileInitial extends UploadAdFileState {}

class UploadAdFileLoading extends UploadAdFileState {
  final int fileCode;

  const UploadAdFileLoading({
    required this.fileCode,
  });

  @override
  List<Object> get props => [fileCode];
}

class UploadAdFileLoaded extends UploadAdFileState {
  final UploadAdFile uploadAdFile;
  final int fileCode;

  const UploadAdFileLoaded({
    required this.uploadAdFile,
    required this.fileCode,
  });

  @override
  List<Object> get props => [
        uploadAdFile,
        fileCode,
      ];
}

class UploadAdFileError extends UploadAdFileState {
  final Failure failure;
  final int fileCode;

  const UploadAdFileError({
    required this.failure,
    required this.fileCode,
  });

  @override
  List<Object> get props => [
        failure,
        fileCode,
      ];
}
