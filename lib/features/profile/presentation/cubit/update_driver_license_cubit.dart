import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/enums/capture_error.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/image_util.dart';
import '../../../../injectable.dart';
import '../../domain/usescases/patch_update_user_drivers_license.dart';

part 'update_driver_license_state.dart';

class UpdateDriverLicenseCubit extends Cubit<UpdateDriverLicenseState> {
  UpdateDriverLicenseCubit() : super(UpdateDriverLicenseInitial());

  PatchUpdateUserDriversLisence patchUpdateUserDriversLisence =
      getIt.get<PatchUpdateUserDriversLisence>();

  void takeDriversLicensePicture(
    BuildContext context,
    ImageSource imageSource,
    String userId,
  ) async {
    emit(UpdateDriverLicenseLoading());
    try {
      final cropResult = await ImageUtil().takePicture(
        context,
        imageSource,
        CropAspectRatioPreset.ratio16x9,
        lockAspectRatio: false,
      );
      Uint8List? uploadFile;

      cropResult.fold(
          (error) => _emitFailure(error), (result) => uploadFile = result);

      if (uploadFile != null) {
        final failureOrResult = await patchUpdateUserDriversLisence.getData(
          userId,
          uploadFile,
        );
        failureOrResult.fold(
          (failure) => _emitFailure(CaptureError.uploadFailed),
          (user) {
            controller.updateUserInfo(user: user);
            emit(UpdateDriverLicenseLoaded(uploadFile));
          },
        );
      } else {
        _emitFailure(CaptureError.unknownError);
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      _emitFailure(CaptureError.unknownError);
    }
  }

  void setLoading() {
    emit(UpdateDriverLicenseLoading());
  }

  void setEditImage(String imageUrl) async {
    emit(UpdateDriverLicenseLoading());
    ByteData byteData = await rootBundle.load(imageUrl);
    emit(UpdateDriverLicenseLoaded(byteData.buffer.asUint8List()));
  }

  void deletePicture() {
    emit(UpdateDriverLicenseInitial());
    emit(UpdateDriverLicenseDeleted());
  }

  _emitFailure(CaptureError error) {
    emit(UpdateDriverLicenseError(error));
  }
}
