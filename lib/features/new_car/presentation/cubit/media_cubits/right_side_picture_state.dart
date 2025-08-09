part of 'right_side_picture_cubit.dart';

abstract class RightSidePictureState extends Equatable {
  const RightSidePictureState();

  @override
  List<Object?> get props => [];
}

class RightSidePictureInitial extends RightSidePictureState {}

class RightSidePictureLoading extends RightSidePictureState {}

class RightSidePictureLoaded extends RightSidePictureState {
  final Uint8List? file;

  const RightSidePictureLoaded(this.file);

  @override
  List<Object?> get props => [file];
}

class RightSidePictureLoadFromNetwork extends RightSidePictureState {
  final String? image;

  const RightSidePictureLoadFromNetwork(this.image);

  @override
  List<Object?> get props => [image];
}

class RightSidePictureError extends RightSidePictureState {
  final CaptureError captureError;

  const RightSidePictureError(this.captureError);

  @override
  List<Object> get props => [captureError];
}

class RightSidePictureDeleted extends RightSidePictureState {}
