part of 'front_picture_cubit.dart';

abstract class FrontPictureState extends Equatable {
  const FrontPictureState();

  @override
  List<Object?> get props => [];
}

class FrontPictureInitial extends FrontPictureState {}

class FrontPictureLoading extends FrontPictureState {}

class FrontPictureLoaded extends FrontPictureState {
  final Uint8List? file;

  const FrontPictureLoaded(this.file);

  @override
  List<Object?> get props => [file];
}

class FrontPictureLoadFromNetwork extends FrontPictureState {
  final String? image;

  const FrontPictureLoadFromNetwork(this.image);

  @override
  List<Object?> get props => [image];
}

class FrontPictureError extends FrontPictureState {
  final CaptureError captureError;

  const FrontPictureError(this.captureError);

  @override
  List<Object> get props => [captureError];
}

class FrontPictureDeleted extends FrontPictureState {}
