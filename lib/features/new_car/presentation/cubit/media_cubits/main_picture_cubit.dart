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

part 'main_picture_state.dart';

class MainPictureCubit extends Cubit<MainPictureState> {
  MainPictureCubit() : super(MainPictureInitial());
  final PostUploadAdFileByTrackId postUploadAdFileByTrackId =
      getIt.get<PostUploadAdFileByTrackId>();
  Uint8List? _lastImage;
  String? _lastImageUrl;

  void takeMainPicture(
    BuildContext context,
    String trackId,
    ImageSource imageSource,
  ) async {
    emit(MainPictureLoading());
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

      final failureOrResult = await postUploadAdFileByTrackId.getData(
        trackId,
        uploadFile,
        1,
      );
      failureOrResult.fold(
        (failure) => _emitFailure(CaptureError.uploadFailed),
        (uploadAdFileResult) {
          _lastImage = uploadFile;
          emit(MainPictureLoaded(uploadFile));
        },
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      _emitFailure(CaptureError.unknownError);
    }
  }

  void setEditImage(String? imageUrl) async {
    emit(MainPictureLoading());
    _lastImageUrl = imageUrl;
    emit(MainPictureLoadFromNetwork(imageUrl));
  }

  Future<void> deletePicture({
    bool deleteFromServer = false,
    String? trackId,
    Uint8List? image,
  }) async {
    clearLastImage();
    if (deleteFromServer) {
      final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

      final resultOrFailure = await deleteByTrackId.getData(trackId, 1);

      resultOrFailure.fold((failure) {
        AppUtil.showToast("Failed to delete picture");
        emit(MainPictureInitial());
        emit(MainPictureLoaded(image));
      }, (success) {
        emit(MainPictureInitial());
        emit(MainPictureDeleted());
      });
    } else {
      emit(MainPictureInitial());
      emit(MainPictureDeleted());
    }
  }

  Future<void> deleteFromServer(String imageUrl, String trackId) async {
    emit(MainPictureLoading());
    clearLastImage();
    final deleteByTrackId = getIt.get<DeleteFileByTrackId>();

    final resultOrFailure = await deleteByTrackId.getData(trackId, 1);

    resultOrFailure.fold((failure) {
      AppUtil.showToast("Failed to delete picture");
      emit(MainPictureInitial());
      emit(MainPictureLoadFromNetwork(imageUrl));
    }, (success) {
      emit(MainPictureInitial());
      emit(MainPictureDeleted());
    });
  }

  void clearLastImage() {
    _lastImage = null;
    _lastImageUrl = null;
  }

  bool get hasImage => _lastImage != null || _lastImageUrl != null;

  void _emitFailure(CaptureError error) {
    if (_lastImage != null) {
      emit(MainPictureError(error));
      emit(MainPictureLoaded(_lastImage));
    } else if (_lastImageUrl != null) {
      emit(MainPictureError(error));
      emit(MainPictureLoadFromNetwork(_lastImageUrl));
    } else {
      emit(MainPictureError(error));
    }
  }
}

Future<String> getSize(Uint8List image) async {
  final decodedImage = await decodeImageFromList(image);
  final bytes = image.lengthInBytes;
  final kb = bytes / 1024;

  return "Image size: ${decodedImage.width}*${decodedImage.height} | File size: $kb KB";
}
