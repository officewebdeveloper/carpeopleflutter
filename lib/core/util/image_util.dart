import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../app_constants/app_consts.dart';
import '../colors/app_colors.dart';
import '../enums/capture_error.dart';
import 'app_util.dart';

class ImageUtil {
  final ImagePicker _picker = ImagePicker();

  Future<Either<CaptureError, Uint8List?>> takePicture(
    BuildContext context,
    ImageSource imageSource,
    CropAspectRatioPreset aspectRatio, {
    bool lockAspectRatio = true,
  }) async {
    CroppedFile? croppedFile;

    try {
      // Pick image
      final XFile? imgFile = await _picker.pickImage(
        source: imageSource,
      );

      if (imgFile != null) {
        // Go to crop page
        croppedFile = await ImageCropper().cropImage(
          sourcePath: imgFile.path,
          // cropStyle: CropStyle.rectangle,
          aspectRatio: CropAspectRatio(
            ratioX: aspectRatio == CropAspectRatioPreset.square ? 1 : 16,
            ratioY: aspectRatio == CropAspectRatioPreset.square ? 1 : 9,
          ),
          compressFormat: ImageCompressFormat.jpg,
          maxWidth: AppConsts.imageWidth,
          maxHeight: AppConsts.imageHeight,
          uiSettings: [
            AndroidUiSettings(
              // ignore: use_build_context_synchronously
              toolbarTitle: AppLocalizations.of(context)?.crop ?? "Crop",
              toolbarColor: Colors.white,
              toolbarWidgetColor: Colors.black,
              activeControlsWidgetColor: AppColors.accentColor,
              hideBottomControls: true,
              initAspectRatio: CropAspectRatioPreset.square,
              lockAspectRatio: lockAspectRatio,
            ),
            IOSUiSettings(
              rectX: aspectRatio == CropAspectRatioPreset.square ? 1 : 16,
              rectY: aspectRatio == CropAspectRatioPreset.square ? 1 : 9,
              aspectRatioLockEnabled: lockAspectRatio,
              aspectRatioPickerButtonHidden: true,
              rotateButtonsHidden: true,
            )
          ],
        );

        SystemChrome.setSystemUIOverlayStyle(
          const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            systemNavigationBarIconBrightness: Brightness.light,
            systemNavigationBarColor: AppColors.navigationBarColor,
          ),
        );

        if (croppedFile != null) {
          return Right(await compressImage(File(croppedFile.path)));
        } else {
          return const Left(CaptureError.operationCancelled);
        }
      } else {
        return const Left(CaptureError.operationCancelled);
      }
    } on PlatformException catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      if (e.code == 'photo_access_denied') {
        return const Left(CaptureError.photoAccessDenied);
      } else {
        return const Left(CaptureError.unknownError);
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      return const Left(CaptureError.unknownError);
    }
  }

  // Compress by 50% quality
  Future<Uint8List?> compressImage(
    File file, {
    int? width,
    int? height,
  }) async {
    var result = await FlutterImageCompress.compressWithFile(
      file.absolute.path,
      minWidth: width ?? AppConsts.imageWidth,
      minHeight: height ?? AppConsts.imageHeight,
      quality: 50,
    );

    return result;
  }
}
