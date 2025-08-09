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

part 'right_side_picture_state.dart';

class RightSidePictureCubit extends Cubit<RightSidePictureState> {
  RightSidePictureCubit() : super(RightSidePictureInitial());
  final PostUploadAdFileByTrackId postUploadAdFileByTrackId =
      getIt.get<PostUploadAdFileByTrackId>();

  Uint8List? _lastImage;
  String? _lastImageUrl;

  void takeRightSidePicture(
    BuildContext context,
    String trackId,
    ImageSource imageSource,
  ) async {
    emit(RightSidePictureLoading());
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
          4,
        );
        failureOrResult.fold(
          (failure) => _emitFailure(CaptureError.uploadFailed),
          (uploadAdFileResult) {
            _lastImage = uploadFile;
            emit(RightSidePictureLoaded(uploadFile));
          },
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      _emitFailure(CaptureError.unknownError);
    }
  }

  void setEditImage(String? imageUrl) async {
    emit(RightSidePictureLoading());
    _lastImageUrl = imageUrl;
    emit(RightSidePictureLoadFromNetwork(imageUrl));
  }

  Future<void> deletePicture({
    bool deleteFromServer = false,
    String? trackId,
    Uint8List? image,
  }) async {
    clearLastImage();
    if (deleteFromServer) {
      final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

      final resultOrFailure = await deleteByTrackId.getData(trackId, 4);

      resultOrFailure.fold((failure) {
        AppUtil.showToast("Failed to delete picture");
        emit(RightSidePictureInitial());
        emit(RightSidePictureLoaded(image));
      }, (success) {
        emit(RightSidePictureInitial());
        emit(RightSidePictureDeleted());
      });
    } else {
      emit(RightSidePictureInitial());
      emit(RightSidePictureDeleted());
    }
  }

  Future<void> deleteFromServer(String? imageUrl, String trackId) async {
    emit(RightSidePictureLoading());
    clearLastImage();
    final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

    final resultOrFailure = await deleteByTrackId.getData(trackId, 4);

    resultOrFailure.fold((failure) {
      AppUtil.showToast("Failed to delete picture");
      emit(RightSidePictureInitial());
      emit(RightSidePictureLoadFromNetwork(imageUrl));
    }, (success) {
      emit(RightSidePictureInitial());
      emit(RightSidePictureDeleted());
    });
  }

  void clearLastImage() {
    _lastImage = null;
    _lastImageUrl = null;
  }

  bool get hasImage => _lastImage != null || _lastImageUrl != null;

  void _emitFailure(CaptureError error) {
    if (_lastImage != null) {
      emit(RightSidePictureError(error));
      emit(RightSidePictureLoaded(_lastImage));
    } else if (_lastImageUrl != null) {
      emit(RightSidePictureError(error));
      emit(RightSidePictureLoadFromNetwork(_lastImageUrl));
    } else {
      emit(RightSidePictureError(error));
    }
  }
}
