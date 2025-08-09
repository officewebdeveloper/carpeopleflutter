import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../../core/enums/new_car_mode.dart';
import '../../../../../core/util/app_util.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../../core/widgets/upload_loading_widget.dart';
import '../../../../home/data/models/car_ad_model.dart';
import '../../bloc/new_add_blocs/check_files_bloc.dart';
import '../../bloc/new_add_blocs/delete_file_bloc.dart';
import '../../bloc/new_add_blocs/upload_ad_file_bloc.dart';
import '../../cubit/media_cubits/back_picture_cubit.dart';
import '../../cubit/media_cubits/back_seat_picture_cubit.dart';
import '../../cubit/media_cubits/car_video_cubit.dart';
import '../../cubit/media_cubits/front_picture_cubit.dart';
import '../../cubit/media_cubits/front_seat_picture_cubit.dart';
import '../../cubit/media_cubits/left_side_picture_cubit.dart';
import '../../cubit/media_cubits/main_picture_cubit.dart';
import '../../cubit/media_cubits/media_picker_locked.dart';
import '../../cubit/media_cubits/right_side_picture_cubit.dart';
import '../../cubit/media_cubits/wheel_picture_cubit.dart';
import '../../cubit/new_car_step_cubit.dart';
import 'step_one_widget.ui.dart';

bool isInitialLoadFirstStep = true;

class StepOneWidget extends StatefulWidget {
  final int step;
  final NewCarMode? newCarMode;
  final CarAdModel carAdModel;
  final ISentrySpan transaction;

  const StepOneWidget({
    Key? key,
    required this.step,
    required this.newCarMode,
    required this.carAdModel,
    required this.transaction,
  }) : super(key: key);

  @override
  State<StepOneWidget> createState() => StepOneWidgetController();
}

class StepOneWidgetController extends State<StepOneWidget> {
  late GetStorageController _controller;

  AppLocalizations? locale;

  String? videoThumbnailUrl;

  late UploadAdFileBloc _uploadAdFileBloc;

  late CheckFilesBloc _checkFilesBloc;

  late DeleteFileBloc _deleteFileBloc;

  late Size mediaQuery;

  double? boxHeight;

  late ISentrySpan step1Transaction;

  @override
  void initState() {
    super.initState();
    step1Transaction = widget.transaction.startChild("step1");
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);
    mediaQuery = MediaQuery.of(context).size;
    _uploadAdFileBloc = BlocProvider.of<UploadAdFileBloc>(
      context,
      listen: false,
    );
    _initComponent(context);

    return StepOneWidgeView(this);
  }

  void onNextTap() {
    try {
      final bool isMediaLocked = context.read<MediaPickerLocked>().state;
      if (!isMediaLocked) {
        if (!context.read<MainPictureCubit>().hasImage) {
          AppUtil.showToast(
            locale!.pleaseAddAllRequestedImages,
          );
        } else {
          if (_getCountOfSelectedImages() < 2) {
            AppUtil.showToast(
              locale!.pleasePickAtLeast3Images,
            );
          } else {
            final videoCubit = context.read<CarVideoCubit>();
            if (videoCubit.video != null) {
              //  && videoCubit.thumbnail != null
              // print('UPDATING VIDEO');
              _uploadAdFileBloc.add(
                PostUploadAdFileEvent(
                  videoCubit.thumbnail,
                  15,
                  _controller.getAdTrackId,
                ),
              );
            } else {
              if (videoCubit.networkThumbnail == null &&
                  videoCubit.thumbnail == null) {
                _deleteFileBloc.add(
                  SendDeleteFileEvent(
                    15,
                    _controller.getAdTrackId,
                  ),
                );
              } else {
                _checkFilesBloc.add(
                  GetCheckFilesEvent(_controller.getAdTrackId),
                );
              }
            }
          }
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }

    // BlocProvider.of<NewCarStepCubit>(context).stepForward();
  }

  void deleteFileStateHandler(BuildContext context, DeleteFileState state) {
    if (state is DeleteFileLoading) {
      if (state.fileCode == 15) {
        AppUtil.showLoading(context);
      }
    }

    if (state is DeleteFileError) {
      if (AppUtil.mapFailureToMessage(context, state.failure).contains('400')) {
        // TODO: check what this is
        Navigator.of(context).pop();
        _checkFilesBloc.add(
          GetCheckFilesEvent(_controller.getAdTrackId),
        );
      } else {
        Navigator.pop(context);
        AppUtil.showFailureToast(context, state.failure);
      }
    }

    if (state is DeleteFileLoaded) {
      // if (state.fileCode == 14) {
      //   _deleteFileBloc.add(
      //     SendDeleteFileEvent(
      //       15,
      //       _controller.getAdTrackId,
      //     ),
      //   );
      // } else {
      Navigator.of(context).pop();
      _checkFilesBloc.add(
        GetCheckFilesEvent(_controller.getAdTrackId),
      );
      // }
    }
  }

  void checkFilesStateHandler(BuildContext context, CheckFilesState state) {
    if (state is CheckFilesError) {
      Navigator.of(context).pop();
      final errorMsg = AppUtil.mapFailureToMessage(context, state.failure);
      step1Transaction.status = SpanStatus.fromString(errorMsg);
      AppUtil.showToast(errorMsg);
    }

    if (state is CheckFilesLoading) {
      AppUtil.showLoading(context);
    }

    if (state is CheckFilesLoaded) {
      Navigator.of(context).pop();
      step1Transaction.status = const SpanStatus.ok();
      step1Transaction.finish();

      context.read<NewCarStepCubit>().stepForward();
    }
  }

  void uploadAdFileStateHandler(
    BuildContext context,
    UploadAdFileState state,
  ) async {
    if (state is UploadAdFileError) {
      if (state.fileCode == 15) {
        // state.fileCode == 14 ||
        Navigator.of(context).pop();
        AppUtil.showFailureToast(context, state.failure);
      }
    }

    if (state is UploadAdFileLoading) {
      if (state.fileCode == 15) {
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) => UploadLoadingWidget(locale!.uploadingVideo),
        );
      }
    }

    if (state is UploadAdFileLoaded) {
      // if (state.fileCode == 14) {
      //   videoThumbnailUrl = state.uploadAdFile.link;
      //   _uploadAdFileBloc.add(
      //     PostUploadAdFileEvent(
      //       context.read<CarVideoCubit>().video,
      //       15,
      //       _controller.getAdTrackId,
      //     ),
      //   );
      // } else
      if (state.fileCode == 15) {
        context.read<CarVideoCubit>().setThumbnailImage(
              state.uploadAdFile.link,
              // videoThumbnailUrl,
            );
        Navigator.of(context).pop();
        _checkFilesBloc.add(
          GetCheckFilesEvent(_controller.getAdTrackId),
        );
      }
    }
  }

  void _initComponent(BuildContext context) {
    boxHeight = ((mediaQuery.width - 40) / 2) / 1.78;

    _checkFilesBloc = BlocProvider.of<CheckFilesBloc>(
      context,
      listen: false,
    );
    _deleteFileBloc = BlocProvider.of<DeleteFileBloc>(
      context,
      listen: false,
    );
    _controller = Get.put(GetStorageController());

    try {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (isInitialLoadFirstStep) {
          // print("IS LOAD FIRST");
          if (widget.newCarMode == NewCarMode.completeAd ||
              widget.newCarMode == NewCarMode.editAd) {
            // print("IS EDIT");
            if (widget.carAdModel.adFiles != null &&
                widget.carAdModel.adFiles!.isNotEmpty &&
                widget.carAdModel.adFiles!.first.imageUrl != null) {
              // print("UPDATING IMAGE");
              BlocProvider.of<MainPictureCubit>(
                context,
                listen: false,
              ).setEditImage(widget.carAdModel.adFiles!.first.imageUrl);
            } else {
              // print("IGNORING IMAGE");
              BlocProvider.of<MainPictureCubit>(
                context,
                listen: false,
              ).deletePicture();
            }
            if (widget.carAdModel.frontImage != null) {
              BlocProvider.of<FrontPictureCubit>(
                context,
                listen: false,
              ).setEditImage(widget.carAdModel.frontImage);
            } else {
              BlocProvider.of<FrontPictureCubit>(
                context,
                listen: false,
              ).deletePicture();
            }
            if (widget.carAdModel.backImage != null) {
              BlocProvider.of<BackPictureCubit>(
                context,
                listen: false,
              ).setEditImage(widget.carAdModel.backImage);
            } else {
              BlocProvider.of<BackPictureCubit>(
                context,
                listen: false,
              ).deletePicture();
            }
            if (widget.carAdModel.lsideImage != null) {
              BlocProvider.of<LeftSidePictureCubit>(
                context,
                listen: false,
              ).setEditImage(widget.carAdModel.lsideImage);
            } else {
              BlocProvider.of<LeftSidePictureCubit>(
                context,
                listen: false,
              ).deletePicture();
            }

            if (widget.carAdModel.rsideImage != null) {
              BlocProvider.of<RightSidePictureCubit>(
                context,
                listen: false,
              ).setEditImage(widget.carAdModel.rsideImage);
            } else {
              BlocProvider.of<RightSidePictureCubit>(
                context,
                listen: false,
              ).deletePicture();
            }

            if (widget.carAdModel.fseatImage != null) {
              BlocProvider.of<FrontSeatPictureCubit>(
                context,
                listen: false,
              ).setEditImage(widget.carAdModel.fseatImage);
            } else {
              BlocProvider.of<FrontSeatPictureCubit>(
                context,
                listen: false,
              ).deletePicture();
            }

            if (widget.carAdModel.bseatImage != null) {
              BlocProvider.of<BackSeatPictureCubit>(
                context,
                listen: false,
              ).setEditImage(widget.carAdModel.bseatImage);
            } else {
              BlocProvider.of<BackSeatPictureCubit>(
                context,
                listen: false,
              ).deletePicture();
            }

            if (widget.carAdModel.wheelImage != null) {
              BlocProvider.of<WheelPictureCubit>(
                context,
                listen: false,
              ).setEditImage(widget.carAdModel.wheelImage);
            } else {
              BlocProvider.of<WheelPictureCubit>(
                context,
                listen: false,
              ).deletePicture();
            }

            if (widget.carAdModel.video != null) {
              // && widget.carAdModel.videoThumbnail != null
              BlocProvider.of<CarVideoCubit>(
                context,
                listen: false,
              ).setThumbnailImage(
                widget.carAdModel.video,
                // widget.carAdModel.videoThumbnail,
              );
            } else {
              BlocProvider.of<CarVideoCubit>(
                context,
                listen: false,
              ).deleteVideoInitial();
            }
          } else {
            BlocProvider.of<MainPictureCubit>(
              context,
              listen: false,
            ).deletePicture();
            BlocProvider.of<FrontPictureCubit>(
              context,
              listen: false,
            ).deletePicture();
            BlocProvider.of<BackPictureCubit>(
              context,
              listen: false,
            ).deletePicture();
            BlocProvider.of<LeftSidePictureCubit>(
              context,
              listen: false,
            ).deletePicture();
            BlocProvider.of<RightSidePictureCubit>(
              context,
              listen: false,
            ).deletePicture();
            BlocProvider.of<FrontSeatPictureCubit>(
              context,
              listen: false,
            ).deletePicture();
            BlocProvider.of<BackSeatPictureCubit>(
              context,
              listen: false,
            ).deletePicture();
            BlocProvider.of<WheelPictureCubit>(
              context,
              listen: false,
            ).deletePicture();

            BlocProvider.of<CarVideoCubit>(
              context,
              listen: false,
            ).deleteVideoInitial();
          }

          isInitialLoadFirstStep = false;
        }
      });
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  int _getCountOfSelectedImages() {
    int selectedImagesCount = 0;

    if (context.read<BackPictureCubit>().hasImage) {
      selectedImagesCount = selectedImagesCount + 1;
    }

    if (context.read<FrontPictureCubit>().hasImage) {
      selectedImagesCount = selectedImagesCount + 1;
    }

    if (context.read<BackSeatPictureCubit>().hasImage) {
      selectedImagesCount = selectedImagesCount + 1;
    }

    if (context.read<FrontSeatPictureCubit>().hasImage) {
      selectedImagesCount = selectedImagesCount + 1;
    }

    if (context.read<RightSidePictureCubit>().hasImage) {
      selectedImagesCount = selectedImagesCount + 1;
    }

    if (context.read<LeftSidePictureCubit>().hasImage) {
      selectedImagesCount = selectedImagesCount + 1;
    }

    if (context.read<WheelPictureCubit>().hasImage) {
      selectedImagesCount = selectedImagesCount + 1;
    }

    return selectedImagesCount;
  }

  Future<bool> onBackPressed() async {
    if (!context.read<MediaPickerLocked>().state) {
      if (widget.newCarMode == NewCarMode.editAd) {
        if (!context.read<MainPictureCubit>().hasImage) {
          AppUtil.showToast(
            AppLocalizations.of(context)!.pleaseAddMainPicture,
          );
          return false;
        } else {
          if (_getCountOfSelectedImages() < 2) {
            AppUtil.showToast(
              locale!.pleasePickAtLeast3Images,
            );
            return false;
          } else {
            return true;
          }
        }
      } else {
        return true;
      }
    } else {
      return false;
    }
  }
}
