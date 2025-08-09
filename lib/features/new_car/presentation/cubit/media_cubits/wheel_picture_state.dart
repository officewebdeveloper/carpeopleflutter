part of 'wheel_picture_cubit.dart';

abstract class WheelPictureState extends Equatable {
  const WheelPictureState();

  @override
  List<Object?> get props => [];
}

class WheelPictureInitial extends WheelPictureState {}

class WheelPictureLoading extends WheelPictureState {}

class WheelPictureLoaded extends WheelPictureState {
  final Uint8List? file;

  const WheelPictureLoaded(this.file);

  @override
  List<Object?> get props => [file];
}

class WheelPictureLoadFromNetwork extends WheelPictureState {
  final String? image;

  const WheelPictureLoadFromNetwork(this.image);

  @override
  List<Object?> get props => [image];
}

class WheelPictureError extends WheelPictureState {
  final CaptureError captureError;

  const WheelPictureError(this.captureError);

  @override
  List<Object> get props => [captureError];
}

class WheelPictureDeleted extends WheelPictureState {}
