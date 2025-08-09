part of 'update_user_image_bloc.dart';

abstract class UpdateUserImageEvent extends Equatable {
  const UpdateUserImageEvent();

  @override
  List<Object?> get props => [];
}

class PatchUpdateUserImageEvent extends UpdateUserImageEvent {
  final String id;
  final Uint8List? image;
  final int from;

  const PatchUpdateUserImageEvent(
    this.id,
    this.image,
    this.from,
  );

  @override
  List<Object?> get props => [
        id,
        image,
      ];
}
