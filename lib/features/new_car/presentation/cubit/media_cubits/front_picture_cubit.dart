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

part 'front_picture_state.dart';

class FrontPictureCubit extends Cubit<FrontPictureState> {
  FrontPictureCubit() : super(FrontPictureInitial());
  final PostUploadAdFileByTrackId postUploadAdFileByTrackId =
      getIt.get<PostUploadAdFileByTrackId>();

  Uint8List? _lastImage;
  String? _lastImageUrl;

  void takeFrontPicture(
      BuildContext context, String trackId, ImageSource imageSource) async {
    emit(FrontPictureLoading());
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
          2,
        );
        failureOrResult.fold(
          (failure) => _emitFailure(CaptureError.uploadFailed),
          (uploadAdFileResult) {
            _lastImage = uploadFile;
            emit(FrontPictureLoaded(uploadFile));
          },
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      _emitFailure(CaptureError.unknownError);
    }
  }

  void setEditImage(String? imageUrl) async {
    emit(FrontPictureLoading());
    _lastImageUrl = imageUrl;
    emit(FrontPictureLoadFromNetwork(imageUrl));
  }

  void clearLastImage() {
    _lastImage = null;
    _lastImageUrl = null;
  }

  bool get hasImage => _lastImage != null || _lastImageUrl != null;

  Future<void> deletePicture({
    bool deleteFromServer = false,
    String? trackId,
    Uint8List? image,
  }) async {
    clearLastImage();
    if (deleteFromServer) {
      final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

      final resultOrFailure = await deleteByTrackId.getData(trackId, 2);

      resultOrFailure.fold((failure) {
        AppUtil.showToast("Failed to delete picture");
        emit(FrontPictureInitial());
        emit(FrontPictureLoaded(image));
      }, (success) {
        emit(FrontPictureInitial());
        emit(FrontPictureDeleted());
      });
    } else {
      emit(FrontPictureInitial());
      emit(FrontPictureDeleted());
    }
  }

  Future<void> deleteFromServer(String? imageUrl, String trackId) async {
    emit(FrontPictureLoading());
    clearLastImage();
    final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

    final resultOrFailure = await deleteByTrackId.getData(trackId, 2);

    resultOrFailure.fold((failure) {
      AppUtil.showToast("Failed to delete picture");
      emit(FrontPictureInitial());
      emit(FrontPictureLoadFromNetwork(imageUrl));
    }, (success) {
      emit(FrontPictureInitial());
      emit(FrontPictureDeleted());
    });
  }

  _emitFailure(CaptureError failure) {
    if (_lastImage != null) {
      emit(FrontPictureError(failure));
      emit(FrontPictureLoaded(_lastImage));
    } else if (_lastImageUrl != null) {
      emit(FrontPictureError(failure));
      emit(FrontPictureLoadFromNetwork(_lastImageUrl));
    } else {
      emit(FrontPictureError(failure));
    }
  }
}
