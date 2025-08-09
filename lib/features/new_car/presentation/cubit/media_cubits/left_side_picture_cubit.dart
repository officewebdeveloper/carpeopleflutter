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

part 'left_side_picture_state.dart';

class LeftSidePictureCubit extends Cubit<LeftSidePictureState> {
  LeftSidePictureCubit() : super(LeftSidePictureInitial());
  final PostUploadAdFileByTrackId _postUploadAdFileByTrackId =
      getIt.get<PostUploadAdFileByTrackId>();

  Uint8List? _lastImage;
  String? _lastImageUrl;

  void takeLeftSidePicture(
    BuildContext context,
    String trackId,
    ImageSource imageSource,
  ) async {
    emit(LeftSidePictureLoading());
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
        final failureOrResult = await _postUploadAdFileByTrackId.getData(
          trackId,
          uploadFile,
          5,
        );
        failureOrResult.fold(
          (failure) => _emitFailure(CaptureError.uploadFailed),
          (uploadAdFileResult) {
            _lastImage = uploadFile;
            emit(LeftSidePictureLoaded(uploadFile));
          },
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      _emitFailure(CaptureError.unknownError);
    }
  }

  void setEditImage(String? imageUrl) async {
    emit(LeftSidePictureLoading());
    _lastImageUrl = imageUrl;
    emit(LeftSidePictureLoadFromNetwork(imageUrl));
  }

  Future<void> deletePicture({
    bool deleteFromServer = false,
    String? trackId,
    Uint8List? image,
  }) async {
    clearLastImage();
    if (deleteFromServer) {
      final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

      final resultOrFailure = await deleteByTrackId.getData(trackId, 5);

      resultOrFailure.fold((failure) {
        AppUtil.showToast("Failed to delete picture");
        emit(LeftSidePictureInitial());
        emit(LeftSidePictureLoaded(image));
      }, (success) {
        emit(LeftSidePictureInitial());
        emit(LeftSidePictureDeleted());
      });
    } else {
      emit(LeftSidePictureInitial());
      emit(LeftSidePictureDeleted());
    }
  }

  Future<void> deleteFromServer(String? imageUrl, String trackId) async {
    clearLastImage();
    emit(LeftSidePictureLoading());
    final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

    final resultOrFailure = await deleteByTrackId.getData(trackId, 5);

    resultOrFailure.fold((failure) {
      AppUtil.showToast("Failed to delete picture");
      emit(LeftSidePictureInitial());
      emit(LeftSidePictureLoadFromNetwork(imageUrl));
    }, (success) {
      emit(LeftSidePictureInitial());
      emit(LeftSidePictureDeleted());
    });
  }

  void clearLastImage() {
    _lastImage = null;
    _lastImageUrl = null;
  }

  bool get hasImage => _lastImage != null || _lastImageUrl != null;

  _emitFailure(CaptureError error) {
    if (_lastImage != null) {
      emit(LeftSidePictureError(error));
      emit(LeftSidePictureLoaded(_lastImage));
    } else if (_lastImageUrl != null) {
      emit(LeftSidePictureError(error));
      emit(LeftSidePictureLoadFromNetwork(_lastImageUrl));
    } else {
      emit(LeftSidePictureError(error));
    }
  }
}
