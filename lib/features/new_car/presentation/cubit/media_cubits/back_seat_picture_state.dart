part of 'back_seat_picture_cubit.dart';

abstract class BackSeatPictureState extends Equatable {
  const BackSeatPictureState();

  @override
  List<Object?> get props => [];
}

class BackSeatPictureInitial extends BackSeatPictureState {}

class BackSeatPictureLoading extends BackSeatPictureState {}

class BackSeatPictureLoaded extends BackSeatPictureState {
  final Uint8List? file;

  const BackSeatPictureLoaded(this.file);

  @override
  List<Object?> get props => [file];
}

class BackSeatPictureLoadFromNetwork extends BackSeatPictureState {
  final String? image;

  const BackSeatPictureLoadFromNetwork(this.image);

  @override
  List<Object?> get props => [image];
}

class BackSeatPictureError extends BackSeatPictureState {
  final CaptureError captureError;

  const BackSeatPictureError(this.captureError);

  @override
  List<Object> get props => [captureError];
}

class BackSeatPictureDeleted extends BackSeatPictureState {}
