part of 'car_video_cubit.dart';

abstract class CarVideoState extends Equatable {
  const CarVideoState();

  @override
  List<Object?> get props => [];
}

class CarVideoInitial extends CarVideoState {}

class CarVideoLoading extends CarVideoState {}

class CarVideoThumbnailLoading extends CarVideoState {}

class CarVideoLoaded extends CarVideoState {
  final String? filePath;
  final Uint8List? file;
  final Uint8List? thumbnal;

  const CarVideoLoaded(this.filePath, this.file, this.thumbnal);

  @override
  List<Object?> get props => [file, thumbnal];
}

class CarVideoThumbnailLoadFromNetwork extends CarVideoState {
  final String? videoUrl;
  // final String? image;

  const CarVideoThumbnailLoadFromNetwork(
    this.videoUrl,
    // this.image,
  );

  @override
  List<Object?> get props => [
        videoUrl,
        // image,
      ];
}

class CarVideoError extends CarVideoState {
  final CaptureError captureError;

  const CarVideoError(this.captureError);

  @override
  List<Object> get props => [captureError];
}

class CarVideoDeleted extends CarVideoState {}
