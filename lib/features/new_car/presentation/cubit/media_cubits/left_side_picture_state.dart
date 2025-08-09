part of 'left_side_picture_cubit.dart';

abstract class LeftSidePictureState extends Equatable {
  const LeftSidePictureState();

  @override
  List<Object?> get props => [];
}

class LeftSidePictureInitial extends LeftSidePictureState {}

class LeftSidePictureLoading extends LeftSidePictureState {}

class LeftSidePictureLoaded extends LeftSidePictureState {
  final Uint8List? file;

  const LeftSidePictureLoaded(this.file);

  @override
  List<Object?> get props => [file];
}

class LeftSidePictureLoadFromNetwork extends LeftSidePictureState {
  final String? image;

  const LeftSidePictureLoadFromNetwork(this.image);

  @override
  List<Object?> get props => [image];
}

class LeftSidePictureError extends LeftSidePictureState {
  final CaptureError captureError;

  const LeftSidePictureError(this.captureError);

  @override
  List<Object> get props => [captureError];
}

class LeftSidePictureDeleted extends LeftSidePictureState {}
