part of 'front_seat_picture_cubit.dart';

abstract class FrontSeatPictureState extends Equatable {
  const FrontSeatPictureState();

  @override
  List<Object?> get props => [];
}

class FrontSeatPictureInitial extends FrontSeatPictureState {}

class FrontSeatPictureLoading extends FrontSeatPictureState {}

class FrontSeatPictureLoaded extends FrontSeatPictureState {
  final Uint8List? file;

  const FrontSeatPictureLoaded(this.file);

  @override
  List<Object?> get props => [file];
}

class FrontSeatPictureLoadFromNetwork extends FrontSeatPictureState {
  final String? image;

  const FrontSeatPictureLoadFromNetwork(this.image);

  @override
  List<Object?> get props => [image];
}

class FrontSeatPictureError extends FrontSeatPictureState {
  final CaptureError captureError;

  const FrontSeatPictureError(this.captureError);

  @override
  List<Object> get props => [captureError];
}

class FrontSeatPictureDeleted extends FrontSeatPictureState {}
