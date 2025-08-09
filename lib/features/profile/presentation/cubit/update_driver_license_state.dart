part of 'update_driver_license_cubit.dart';

abstract class UpdateDriverLicenseState extends Equatable {
  const UpdateDriverLicenseState();

  @override
  List<Object?> get props => [];
}

class UpdateDriverLicenseInitial extends UpdateDriverLicenseState {}

class UpdateDriverLicenseLoading extends UpdateDriverLicenseState {}

class UpdateDriverLicenseUpdate extends UpdateDriverLicenseState {
  final Uint8List? file;

  const UpdateDriverLicenseUpdate(this.file);

  @override
  List<Object?> get props => [file];
}

class UpdateDriverLicenseLoaded extends UpdateDriverLicenseState {
  final Uint8List? file;
  const UpdateDriverLicenseLoaded(
    this.file,
  );

  @override
  List<Object?> get props => [file];
}

class UpdateDriverLicenseError extends UpdateDriverLicenseState {
  final CaptureError captureError;

  const UpdateDriverLicenseError(this.captureError);

  @override
  List<Object> get props => [captureError];
}

class UpdateDriverLicenseDeleted extends UpdateDriverLicenseState {}
