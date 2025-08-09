import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/app_constants/app_images.dart';
import '../../../../../core/colors/app_colors.dart';
import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/styles/text_styles.dart';
import '../../../../../core/util/app_util.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../../core/widgets/custom_image.dart';
import '../../cubit/media_cubits/media_picker_locked.dart';
import '../../cubit/media_cubits/right_side_picture_cubit.dart';

class RightSidePictureBox extends StatelessWidget {
  const RightSidePictureBox({
    Key? key,
    required this.locale,
    required this.boxHeight,
  }) : super(key: key);

  final AppLocalizations locale;
  final double boxHeight;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocConsumer<RightSidePictureCubit, RightSidePictureState>(
        listener: (context, state) {
          if (state is RightSidePictureError) {
            context.read<MediaPickerLocked>().setUnlocked();
            AppUtil.showToast(
                AppUtil.captureErrorMessage(context, state.captureError));
          }
        },
        builder: (context, state) {
          Widget child = AppUtil.getImage(
            AppImages.svgCarRightSide,
            boxHeight * 1,
            boxHeight * 1,
          );
          Widget takePic = Text(
            locale.takePhoto,
            style: TextStyles.textExtraSmallBold,
          );
          if (state is RightSidePictureLoading) {
            context.read<MediaPickerLocked>().setLocked();
            child = Text(
              locale.loading,
              style: TextStyles.textSmall
                  .copyWith(color: AppColors.textSubtitleColor),
            );
          } else if (state is RightSidePictureLoaded) {
            context.read<MediaPickerLocked>().setUnlocked();
            takePic = Text(
              locale.changePhoto,
              style: TextStyles.textExtraSmallBold,
            );
            child = ClipRRect(
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              child: Image.memory(
                state.file!,
                fit: BoxFit.cover,
                height: boxHeight,
                width: double.infinity,
              ),
            );
          } else if (state is RightSidePictureLoadFromNetwork) {
            context.read<MediaPickerLocked>().setUnlocked();
            takePic = Text(
              locale.changePhoto,
              style: TextStyles.textExtraSmallBold,
            );
            child = ClipRRect(
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              child: CustomImage(
                imageUrl: state.image!,
                placeHolder: Image.asset(
                  AppImages.mainPlaceholder,
                  fit: BoxFit.cover,
                  height: boxHeight,
                  width: double.infinity,
                ),
                height: boxHeight,
                width: double.infinity,
              ),
            );
          } else if (state is RightSidePictureDeleted) {
            context.read<MediaPickerLocked>().setUnlocked();
          } else {
            child = AppUtil.getImage(
              AppImages.svgCarRightSide,
              boxHeight * 1,
              boxHeight * 1,
            );
          }

          return GestureDetector(
            onTap: () {
              final bool isMediaLocked =
                  context.read<MediaPickerLocked>().state;
              if (!isMediaLocked) {
                if (state is RightSidePictureLoaded) {
                  AppUtil.showPictureDialog(
                      context: context,
                      title: locale.changePhoto,
                      onCameraTap: () {
                        context
                            .read<RightSidePictureCubit>()
                            .takeRightSidePicture(
                              context,
                              controller.getAdTrackId,
                              ImageSource.camera,
                            );
                        Navigator.of(context).pop();
                      },
                      onGalleryTap: () {
                        context
                            .read<RightSidePictureCubit>()
                            .takeRightSidePicture(
                              context,
                              controller.getAdTrackId,
                              ImageSource.gallery,
                            );
                        Navigator.of(context).pop();
                      },
                      onDeleteTap: () {
                        context.read<RightSidePictureCubit>().deletePicture(
                              deleteFromServer: true,
                              image: state.file,
                              trackId: controller.getAdTrackId,
                            );
                        Navigator.of(context).pop();
                      });
                } else if (state is RightSidePictureLoadFromNetwork) {
                  AppUtil.showPictureDialog(
                      context: context,
                      title: locale.changePhoto,
                      onCameraTap: () {
                        context
                            .read<RightSidePictureCubit>()
                            .takeRightSidePicture(
                              context,
                              controller.getAdTrackId,
                              ImageSource.camera,
                            );
                        Navigator.of(context).pop();
                      },
                      onGalleryTap: () {
                        context
                            .read<RightSidePictureCubit>()
                            .takeRightSidePicture(
                              context,
                              controller.getAdTrackId,
                              ImageSource.gallery,
                            );
                        Navigator.of(context).pop();
                      },
                      onDeleteTap: () {
                        context.read<RightSidePictureCubit>().deleteFromServer(
                              state.image,
                              controller.getAdTrackId,
                            );
                        Navigator.of(context).pop();
                      });
                } else {
                  AppUtil.showPictureDialog(
                    context: context,
                    title: locale.takePhoto,
                    onCameraTap: () {
                      context
                          .read<RightSidePictureCubit>()
                          .takeRightSidePicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.camera,
                          );
                      Navigator.of(context).pop();
                    },
                    onGalleryTap: () {
                      context
                          .read<RightSidePictureCubit>()
                          .takeRightSidePicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.gallery,
                          );
                      Navigator.of(context).pop();
                    },
                  );
                }
              }
            },
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  height: boxHeight,
                  decoration: StyleConsts.boxBorder,
                  child: Center(
                    child: child,
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    top: StyleConsts.margin,
                    start: StyleConsts.margin,
                    end: StyleConsts.margin,
                  ),
                  alignment: Alignment.centerLeft,
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        locale.rightSide,
                        style: TextStyles.textSmallBold,
                      ),
                      Container(child: takePic)
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
