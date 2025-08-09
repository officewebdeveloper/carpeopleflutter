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

part 'front_seat_picture_state.dart';

class FrontSeatPictureCubit extends Cubit<FrontSeatPictureState> {
  FrontSeatPictureCubit() : super(FrontSeatPictureInitial());
  final PostUploadAdFileByTrackId postUploadAdFileByTrackId =
      getIt.get<PostUploadAdFileByTrackId>();

  Uint8List? _lastImage;
  String? _lastImageUrl;

  void takeFrontSeatPicture(
    BuildContext context,
    String trackId,
    ImageSource imageSource,
  ) async {
    emit(FrontSeatPictureLoading());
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
          6,
        );
        failureOrResult.fold(
          (failure) => _emitFailure(CaptureError.uploadFailed),
          (uploadAdFileResult) {
            _lastImage = uploadFile;
            emit(FrontSeatPictureLoaded(uploadFile));
          },
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      _emitFailure(CaptureError.unknownError);
    }
  }

  void setEditImage(String? imageUrl) async {
    emit(FrontSeatPictureLoading());
    _lastImageUrl = imageUrl;
    emit(FrontSeatPictureLoadFromNetwork(imageUrl));
  }

  Future<void> deletePicture({
    bool deleteFromServer = false,
    String? trackId,
    Uint8List? image,
  }) async {
    clearLastImage();
    if (deleteFromServer) {
      final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

      final resultOrFailure = await deleteByTrackId.getData(trackId, 6);

      resultOrFailure.fold((failure) {
        AppUtil.showToast("Failed to delete picture");
        emit(FrontSeatPictureInitial());
        emit(FrontSeatPictureLoaded(image));
      }, (success) {
        emit(FrontSeatPictureInitial());
        emit(FrontSeatPictureDeleted());
      });
    } else {
      emit(FrontSeatPictureInitial());
      emit(FrontSeatPictureDeleted());
    }
  }

  Future<void> deleteFromServer(String? imageUrl, String trackId) async {
    emit(FrontSeatPictureLoading());
    clearLastImage();
    final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

    final resultOrFailure = await deleteByTrackId.getData(trackId, 6);

    resultOrFailure.fold((failure) {
      AppUtil.showToast("Failed to delete picture");
      emit(FrontSeatPictureInitial());
      emit(FrontSeatPictureLoadFromNetwork(imageUrl));
    }, (success) {
      emit(FrontSeatPictureInitial());
      emit(FrontSeatPictureDeleted());
    });
  }

  void clearLastImage() {
    _lastImage = null;
    _lastImageUrl = null;
  }

  bool get hasImage => _lastImage != null || _lastImageUrl != null;

  void _emitFailure(CaptureError error) {
    if (_lastImage != null) {
      emit(FrontSeatPictureError(error));
      emit(FrontSeatPictureLoaded(_lastImage));
    } else if (_lastImageUrl != null) {
      emit(FrontSeatPictureError(error));
      emit(FrontSeatPictureLoadFromNetwork(_lastImageUrl));
    } else {
      emit(FrontSeatPictureError(error));
    }
  }
}
