import 'dart:io';
import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/capture_error.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/image_util.dart';

part 'edit_profile_image_state.dart';

class EditProfileImageCubit extends Cubit<EditProfileImageState> {
  EditProfileImageCubit() : super(EditProfileImageInitial());

  final ImagePicker _picker = ImagePicker();
  CroppedFile? _croppedFile;

  // ignore: avoid_void_async
  void takeProfilePicture(
    BuildContext context,
    ImageSource imageSource,
    Uint8List? lastImage,
    int from,
  ) async {
    XFile? pickedFile;

    emit(EditProfileImageLoading());
    try {
      if (state is EditProfileImageLoaded) {
        if (!kIsWeb) {
          if (_croppedFile != null) {
            // _croppedFile!.delete();
          }
        }
      }
      pickedFile = await _picker.pickImage(
        source: imageSource,
        imageQuality: kIsWeb ? 50 : null,
        preferredCameraDevice: CameraDevice.rear,
      );

      if (pickedFile != null) {
        if (!kIsWeb) {
          _croppedFile = await ImageCropper().cropImage(
            sourcePath: pickedFile.path,
            // cropStyle: CropStyle.rectangle,
            aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
            compressFormat: ImageCompressFormat.jpg,
            maxWidth: AppConsts.profileImageSize,
            maxHeight: AppConsts.profileImageSize,
            uiSettings: [
              AndroidUiSettings(
                // ignore: use_build_context_synchronously
                toolbarTitle: AppLocalizations.of(context)!.crop,
                toolbarColor: Colors.white,
                toolbarWidgetColor: Colors.black,
                activeControlsWidgetColor: AppColors.accentColor,
                hideBottomControls: true,
                initAspectRatio: CropAspectRatioPreset.square,
                lockAspectRatio: true,
              ),
              IOSUiSettings(
                rectX: 1,
                rectY: 1,
                aspectRatioLockEnabled: true,
                aspectRatioPickerButtonHidden: true,
              )
            ],
          );

          if (_croppedFile != null) {
            emit(EditProfileImageLoaded(
              await ImageUtil().compressImage(
                File(_croppedFile!.path),
                width: AppConsts.profileImageSize,
                height: AppConsts.profileImageSize,
              ),
              from,
            ));
          } else {
            if (lastImage != null) {
              emit(
                  const EditProfileImageError(CaptureError.operationCancelled));
              emit(EditProfileImageLoaded(lastImage, from));
            } else {
              emit(
                  const EditProfileImageError(CaptureError.operationCancelled));
            }
          }
        }
      } else {
        if (lastImage != null) {
          emit(const EditProfileImageError(CaptureError.operationCancelled));
          emit(EditProfileImageLoaded(lastImage, from));
        } else {
          emit(const EditProfileImageError(CaptureError.operationCancelled));
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      if (lastImage != null) {
        emit(const EditProfileImageError(CaptureError.unknownError));
        emit(EditProfileImageLoaded(lastImage, from));
      } else {
        emit(const EditProfileImageError(CaptureError.unknownError));
      }
    }
  }

  Future<void> updateProfileImage() async {
    if (_croppedFile != null) {
      emit(EditProfileImageUpdate(
        await ImageUtil().compressImage(File(_croppedFile!.path)),
      ));
    } else {
      emit(EditProfileImageDeleted());
    }
  }

  void setLoading() {
    emit(EditProfileImageLoading());
  }

  void setEditImage(String imageUrl, int from) async {
    emit(EditProfileImageLoading());
    ByteData byteData = await rootBundle.load(imageUrl);
    emit(EditProfileImageLoaded(byteData.buffer.asUint8List(), from));
  }

  void deletePicture() {
    if (!kIsWeb) {
      if (_croppedFile != null) {
        // _croppedFile!.delete();
      }
    }
    emit(EditProfileImageInitial());
    emit(EditProfileImageDeleted());
  }
}
