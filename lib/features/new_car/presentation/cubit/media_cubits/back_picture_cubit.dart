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

part 'back_picture_state.dart';

class BackPictureCubit extends Cubit<BackPictureState> {
  BackPictureCubit() : super(BackPictureInitial());
  final PostUploadAdFileByTrackId postUploadAdFileByTrackId =
      getIt.get<PostUploadAdFileByTrackId>();

  Uint8List? _lastImage;
  String? _lastImageUrl;

  void takeBackPicture(
      BuildContext context, String trackId, ImageSource imageSource) async {
    emit(BackPictureLoading());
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
          3,
        );
        failureOrResult.fold(
          (failure) => _emitFailure(CaptureError.uploadFailed),
          (uploadAdFileResult) {
            _lastImage = uploadFile;
            emit(BackPictureLoaded(uploadFile));
          },
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      _emitFailure(CaptureError.unknownError);
    }
  }

  void setEditImage(String? imageUrl) async {
    emit(BackPictureLoading());
    _lastImageUrl = imageUrl;
    emit(BackPictureLoadFromNetwork(imageUrl));
  }

  void _emitFailure(CaptureError error) {
    if (_lastImage != null) {
      emit(BackPictureError(error));
      emit(BackPictureLoaded(_lastImage));
    } else if (_lastImageUrl != null) {
      emit(BackPictureError(error));
      emit(BackPictureLoadFromNetwork(_lastImageUrl));
    } else {
      emit(BackPictureError(error));
    }
  }

  Future<void> deletePicture({
    bool deleteFromServer = false,
    String? trackId,
    Uint8List? image,
  }) async {
    emit(BackPictureLoading());

    clearLastImage();

    if (deleteFromServer) {
      final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

      final resultOrFailure = await deleteByTrackId.getData(trackId, 3);

      resultOrFailure.fold((failure) {
        AppUtil.showToast("Failed to delete picture");
        emit(BackPictureInitial());
        emit(BackPictureLoaded(image));
      }, (success) {
        emit(BackPictureInitial());
        emit(BackPictureDeleted());
      });
    } else {
      emit(BackPictureInitial());
      emit(BackPictureDeleted());
    }
  }

  void clearLastImage() {
    _lastImage = null;
    _lastImageUrl = null;
  }

  bool get hasImage => _lastImage != null || _lastImageUrl != null;

  Future<void> deleteFromServer(String? imageUrl, String trackId) async {
    emit(BackPictureLoading());
    clearLastImage();
    final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

    final resultOrFailure = await deleteByTrackId.getData(trackId, 3);

    resultOrFailure.fold((failure) {
      AppUtil.showToast("Failed to delete picture");
      emit(BackPictureInitial());
      emit(BackPictureLoadFromNetwork(imageUrl));
    }, (success) {
      emit(BackPictureInitial());
      emit(BackPictureDeleted());
    });
  }
}
