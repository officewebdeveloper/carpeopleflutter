part of 'back_picture_cubit.dart';

abstract class BackPictureState extends Equatable {
  const BackPictureState();

  @override
  List<Object?> get props => [];
}

class BackPictureInitial extends BackPictureState {}

class BackPictureLoading extends BackPictureState {}

class BackPictureLoaded extends BackPictureState {
  final Uint8List? file;

  const BackPictureLoaded(this.file);

  @override
  List<Object?> get props => [file];
}

class BackPictureLoadFromNetwork extends BackPictureState {
  final String? image;

  const BackPictureLoadFromNetwork(this.image);

  @override
  List<Object?> get props => [image];
}

class BackPictureError extends BackPictureState {
  final CaptureError captureError;

  const BackPictureError(this.captureError);

  @override
  List<Object> get props => [captureError];
}

class BackPictureDeleted extends BackPictureState {}
