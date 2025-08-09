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

part 'back_seat_picture_state.dart';

class BackSeatPictureCubit extends Cubit<BackSeatPictureState> {
  BackSeatPictureCubit() : super(BackSeatPictureInitial());
  final PostUploadAdFileByTrackId postUploadAdFileByTrackId =
      getIt.get<PostUploadAdFileByTrackId>();

  Uint8List? _lastImage;
  String? _lastImageUrl;

  void takeBackSeatPicture(
    BuildContext context,
    String trackId,
    ImageSource imageSource,
  ) async {
    emit(BackSeatPictureLoading());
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
          7,
        );
        failureOrResult.fold(
          (failure) => _emitFailure(CaptureError.uploadFailed),
          (uploadAdFileResult) {
            _lastImage = uploadFile;
            emit(BackSeatPictureLoaded(uploadFile));
          },
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      _emitFailure(CaptureError.unknownError);
    }
  }

  void setEditImage(String? imageUrl) async {
    emit(BackSeatPictureLoading());
    _lastImageUrl = imageUrl;
    emit(BackSeatPictureLoadFromNetwork(imageUrl));
  }

  Future<void> deletePicture({
    bool deleteFromServer = false,
    String? trackId,
    Uint8List? image,
  }) async {
    clearLastImage();
    if (deleteFromServer) {
      final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

      final resultOrFailure = await deleteByTrackId.getData(trackId, 7);

      resultOrFailure.fold((failure) {
        AppUtil.showToast("Failed to delete picture");
        emit(BackSeatPictureInitial());
        emit(BackSeatPictureLoaded(image));
      }, (success) {
        emit(BackSeatPictureInitial());
        emit(BackSeatPictureDeleted());
      });
    } else {
      emit(BackSeatPictureInitial());
      emit(BackSeatPictureDeleted());
    }
  }

  Future<void> deleteFromServer(String? imageUrl, String trackId) async {
    emit(BackSeatPictureLoading());
    clearLastImage();
    final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

    final resultOrFailure = await deleteByTrackId.getData(trackId, 7);

    resultOrFailure.fold((failure) {
      AppUtil.showToast("Failed to delete picture");
      emit(BackSeatPictureInitial());
      emit(BackSeatPictureLoadFromNetwork(imageUrl));
    }, (success) {
      emit(BackSeatPictureInitial());
      emit(BackSeatPictureDeleted());
    });
  }

  void clearLastImage() {
    _lastImage = null;
    _lastImageUrl = null;
  }

  bool get hasImage => _lastImage != null || _lastImageUrl != null;

  void _emitFailure(CaptureError error) {
    if (_lastImage != null) {
      emit(BackSeatPictureError(error));
      emit(BackSeatPictureLoaded(_lastImage));
    } else if (_lastImageUrl != null) {
      emit(BackSeatPictureError(error));
      emit(BackSeatPictureLoadFromNetwork(_lastImageUrl));
    } else {
      emit(BackSeatPictureError(error));
    }
  }
}
