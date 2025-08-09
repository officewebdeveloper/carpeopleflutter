import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/usescases/patch_update_user_image.dart';

part 'update_user_image_event.dart';
part 'update_user_image_state.dart';

@injectable
class UpdateUserImageBloc
    extends Bloc<UpdateUserImageEvent, UpdateUserImageState> {
  UpdateUserImageBloc(
    this.patchUpdateUserImage,
  ) : super(UpdateUserImageInitial()) {
    on<PatchUpdateUserImageEvent>(
      (event, emit) async {
        emit(UpdateUserImageLoading());
        final failureOrList = await patchUpdateUserImage!.getData(
          event.id,
          event.image,
        );
        emit(
          failureOrList.fold(
            (failure) => UpdateUserImageError(
              failure: failure,
            ),
            (user) => UpdateUserImageLoaded(user, event.from),
          ),
        );
      },
    );
  }

  final PatchUpdateUserImage? patchUpdateUserImage;
}
