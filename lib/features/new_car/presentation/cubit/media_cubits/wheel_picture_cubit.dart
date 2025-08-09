import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/enums/capture_error.dart';
import '../../../../../core/util/app_util.dart';
import '../../../../../core/util/image_util.dart';
import '../../../../../injectable.dart';
import '../../../domain/usescases/delete_file_by_track_id.dart';
import '../../../domain/usescases/post_upload_ad_file_by_track_id.dart';

part 'wheel_picture_state.dart';

class WheelPictureCubit extends Cubit<WheelPictureState> {
  WheelPictureCubit() : super(WheelPictureInitial());
  final PostUploadAdFileByTrackId postUploadAdFileByTrackId =
      getIt.get<PostUploadAdFileByTrackId>();

  Uint8List? _lastImage;
  String? _lastImageUrl;

  void takeWheelPicture(
    BuildContext context,
    String trackId,
    ImageSource imageSource,
  ) async {
    emit(WheelPictureLoading());
    try {
      final cropResult = await ImageUtil().takePicture(
        context,
        imageSource,
        CropAspectRatioPreset.ratio16x9,
      );
      Uint8List? uploadFile;

      cropResult.fold(
        (error) => _emitFailure(error),
        (croppedFile) => uploadFile = croppedFile,
      );

      if (uploadFile != null) {
        final failureOrResult = await postUploadAdFileByTrackId.getData(
          trackId,
          uploadFile,
          8,
        );
        failureOrResult.fold(
          (failure) => _emitFailure(CaptureError.uploadFailed),
          (uploadAdFileResult) {
            _lastImage = uploadFile;
            emit(WheelPictureLoaded(uploadFile));
          },
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      _emitFailure(CaptureError.unknownError);
    }
  }

  void setEditImage(String? imageUrl) async {
    emit(WheelPictureLoading());
    _lastImageUrl = imageUrl;
    emit(WheelPictureLoadFromNetwork(imageUrl));
  }

  Future<void> deletePicture({
    bool deleteFromServer = false,
    String? trackId,
    Uint8List? image,
  }) async {
    clearLastImage();
    if (deleteFromServer) {
      final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

      final resultOrFailure = await deleteByTrackId.getData(trackId, 8);

      resultOrFailure.fold((failure) {
        AppUtil.showToast("Failed to delete picture");
        emit(WheelPictureInitial());
        emit(WheelPictureLoaded(image));
      }, (success) {
        emit(WheelPictureInitial());
        emit(WheelPictureDeleted());
      });
    } else {
      emit(WheelPictureInitial());
      emit(WheelPictureDeleted());
    }
  }

  Future<void> deleteFromServer(String? imageUrl, String trackId) async {
    emit(WheelPictureLoading());
    clearLastImage();
    final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

    final resultOrFailure = await deleteByTrackId.getData(trackId, 8);

    resultOrFailure.fold((failure) {
      AppUtil.showToast("Failed to delete picture");
      emit(WheelPictureInitial());
      emit(WheelPictureLoadFromNetwork(imageUrl));
    }, (success) {
      emit(WheelPictureInitial());
      emit(WheelPictureDeleted());
    });
  }

  void clearLastImage() {
    _lastImage = null;
    _lastImageUrl = null;
  }

  bool get hasImage => _lastImage != null || _lastImageUrl != null;

  void _emitFailure(CaptureError error) {
    if (_lastImage != null) {
      emit(WheelPictureError(error));
      emit(WheelPictureLoaded(_lastImage));
    } else if (_lastImageUrl != null) {
      emit(WheelPictureError(error));
      emit(WheelPictureLoadFromNetwork(_lastImageUrl));
    } else {
      emit(WheelPictureError(error));
    }
  }
}
