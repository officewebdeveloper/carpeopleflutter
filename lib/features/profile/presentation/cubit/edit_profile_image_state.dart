part of 'edit_profile_image_cubit.dart';

abstract class EditProfileImageState extends Equatable {
  const EditProfileImageState();

  @override
  List<Object?> get props => [];
}

class EditProfileImageInitial extends EditProfileImageState {}

class EditProfileImageLoading extends EditProfileImageState {}

class EditProfileImageUpdate extends EditProfileImageState {
  final Uint8List? file;

  const EditProfileImageUpdate(this.file);

  @override
  List<Object?> get props => [file];
}

class EditProfileImageLoaded extends EditProfileImageState {
  final Uint8List? file;
  final int from;

  const EditProfileImageLoaded(
    this.file,
    this.from,
  );

  @override
  List<Object?> get props => [file, from];
}

class EditProfileImageError extends EditProfileImageState {
  final CaptureError captureError;

  const EditProfileImageError(this.captureError);

  @override
  List<Object> get props => [captureError];
}

class EditProfileImageDeleted extends EditProfileImageState {}
