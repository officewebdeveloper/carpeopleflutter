part of 'update_user_image_bloc.dart';

abstract class UpdateUserImageState extends Equatable {
  const UpdateUserImageState();

  @override
  List<Object> get props => [];
}

class UpdateUserImageInitial extends UpdateUserImageState {}

class UpdateUserImageLoading extends UpdateUserImageState {}

class UpdateUserImageLoaded extends UpdateUserImageState {
  final User user;
  final int from;

  const UpdateUserImageLoaded(
    this.user,
    this.from,
  );

  @override
  List<Object> get props => [user];
}

class UpdateUserImageError extends UpdateUserImageState {
  final Failure failure;

  const UpdateUserImageError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
