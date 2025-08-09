part of 'main_picture_cubit.dart';

abstract class MainPictureState extends Equatable {
  const MainPictureState();

  @override
  List<Object?> get props => [];
}

class MainPictureInitial extends MainPictureState {}

class MainPictureLoading extends MainPictureState {}

class MainPictureLoaded extends MainPictureState {
  final Uint8List? file;

  const MainPictureLoaded(this.file);

  @override
  List<Object?> get props => [file];
}

class MainPictureLoadFromNetwork extends MainPictureState {
  final String? image;

  const MainPictureLoadFromNetwork(this.image);

  @override
  List<Object?> get props => [image];
}

class MainPictureError extends MainPictureState {
  final CaptureError captureError;

  const MainPictureError(this.captureError);

  @override
  List<Object> get props => [captureError];
}

class MainPictureDeleted extends MainPictureState {}
