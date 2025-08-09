import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_compress/video_compress.dart';

import '../../../../../core/app_constants/app_consts.dart';
import '../../../../../core/app_constants/app_images.dart';
import '../../../../../core/enums/capture_error.dart';
import '../../../../../core/util/app_util.dart';

part 'car_video_state.dart';

class CarVideoCubit extends Cubit<CarVideoState> {
  CarVideoCubit() : super(CarVideoInitial());
  final ImagePicker _picker = ImagePicker();

  String? _lastVideoPath;

  Uint8List? _lastVideo;

  Uint8List? _videoThumbnail;

  Uint8List? _videoThumbnailNetwork;

  // ignore: avoid_void_async
  void takeVideo(ImageSource videoSource) async {
    XFile? pickedFile;
    emit(CarVideoLoading());

    try {
      pickedFile = await _picker.pickVideo(
        source: videoSource,
        maxDuration: const Duration(seconds: 60),
        preferredCameraDevice: CameraDevice.rear,
      );
      if (pickedFile != null) {
        final info = await VideoCompress.getMediaInfo(pickedFile.path);

        if ((info.duration! / 1000) > 60) {
          emit(const CarVideoError(CaptureError.videoIsMoreThan60Seconds));
        } else {
          final MediaInfo? mediaInfo = await VideoCompress.compressVideo(
            pickedFile.path,
            quality: VideoQuality.Res1280x720Quality,
            deleteOrigin: true,
            frameRate: 24,
          );

          if (mediaInfo != null) {
            final thumbnail = await VideoCompress.getByteThumbnail(
              mediaInfo.path!,
              quality: 50,
              position: -1,
            );
            final PickedFile aPickedFile = PickedFile(mediaInfo.path!);
            _lastVideo = await aPickedFile.readAsBytes();
            _videoThumbnail = thumbnail;
            _lastVideoPath = aPickedFile.path;
            emit(
              CarVideoLoaded(
                _lastVideoPath,
                _lastVideo,
                thumbnail,
              ),
            );
          } else {
            if (hasVideo) {
              emit(const CarVideoError(CaptureError.unknownError));

              emit(
                CarVideoLoaded(
                  _lastVideoPath,
                  _lastVideo,
                  _videoThumbnail,
                ),
              );
            } else {
              emit(const CarVideoError(CaptureError.unknownError));
            }
          }
        }
      } else {
        if (hasVideo) {
          emit(const CarVideoError(CaptureError.operationCancelled));
          emit(
            CarVideoLoaded(
              _lastVideoPath,
              _lastVideo,
              _videoThumbnail,
            ),
          );
        } else {
          emit(const CarVideoError(CaptureError.operationCancelled));
        }
      }
    } on PlatformException catch (e) {
      AppUtil.captureException(e);
      if (e.code == 'photo_access_denied') {
        if (hasVideo) {
          emit(const CarVideoError(CaptureError.photoAccessDenied));
          emit(
            CarVideoLoaded(
              _lastVideoPath,
              _lastVideo,
              _videoThumbnail,
            ),
          );
        } else {
          emit(CarVideoInitial());
          emit(const CarVideoError(CaptureError.photoAccessDenied));
        }
      } else {
        if (hasVideo) {
          emit(const CarVideoError(CaptureError.unknownError));
          emit(
            CarVideoLoaded(
              _lastVideoPath,
              _lastVideo,
              _videoThumbnail,
            ),
          );
        } else {
          emit(const CarVideoError(CaptureError.unknownError));
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      if (hasVideo) {
        emit(const CarVideoError(CaptureError.unknownError));
        emit(
          CarVideoLoaded(
            _lastVideoPath,
            _lastVideo,
            _videoThumbnail,
          ),
        );
      } else {
        emit(const CarVideoError(CaptureError.unknownError));
      }
    }
  }

  Future<Uint8List> getVideoThumnail() async {
    var bytes = await rootBundle.load(AppImages.mainPlaceholder);

    return bytes.buffer.asUint8List();
  }

  Uint8List? get video => _lastVideo;
  Uint8List? get thumbnail => _videoThumbnail;
  Uint8List? get networkThumbnail => _videoThumbnailNetwork;

  bool get hasVideo =>
      _lastVideoPath != null && _lastVideo != null && _videoThumbnail != null;

  void clearVideoFiles() {
    _lastVideo = null;
    _videoThumbnail = null;
    _videoThumbnailNetwork = null;
    _lastVideoPath = null;
  }

  void setThumbnailImage(String? videoUrl) async {
    // , String? imageUrl
    emit(CarVideoThumbnailLoading());
    _videoThumbnailNetwork = Uint8List.fromList([]);
    _lastVideo = null;
    _videoThumbnail = null;
    _lastVideoPath = null;
    emit(CarVideoThumbnailLoadFromNetwork(
      videoUrl,
    )); // imageUrl
  }

  void deleteVideo() async {
    if (!kIsWeb) {
      await VideoCompress.deleteAllCache();
    }
    emit(CarVideoInitial());
    clearVideoFiles();
    emit(CarVideoDeleted());
  }

  void deleteVideoInitial() async {
    clearVideoFiles();
    emit(CarVideoInitial());
    emit(CarVideoDeleted());
  }
}
