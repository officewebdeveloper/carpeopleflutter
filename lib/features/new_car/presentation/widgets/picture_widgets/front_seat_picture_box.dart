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
import '../../cubit/media_cubits/front_seat_picture_cubit.dart';
import '../../cubit/media_cubits/media_picker_locked.dart';

class FrontSeatPictureBox extends StatelessWidget {
  const FrontSeatPictureBox({
    Key? key,
    required this.locale,
    required this.boxHeight,
  }) : super(key: key);

  final AppLocalizations locale;
  final double boxHeight;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocConsumer<FrontSeatPictureCubit, FrontSeatPictureState>(
        listener: (context, state) {
          if (state is FrontSeatPictureError) {
            context.read<MediaPickerLocked>().setUnlocked();
            AppUtil.showToast(
                AppUtil.captureErrorMessage(context, state.captureError));
          }
        },
        builder: (context, state) {
          Widget child = AppUtil.getImage(
            AppImages.svgCarFrontSeat,
            boxHeight * 0.9,
            boxHeight * 0.9,
          );
          Widget takePic = Text(
            locale.takePhoto,
            style: TextStyles.textExtraSmallBold,
          );
          if (state is FrontSeatPictureLoading) {
            context.read<MediaPickerLocked>().setLocked();
            child = Text(
              locale.loading,
              style: TextStyles.textSmall
                  .copyWith(color: AppColors.textSubtitleColor),
            );
          } else if (state is FrontSeatPictureLoaded) {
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
          } else if (state is FrontSeatPictureLoadFromNetwork) {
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
          } else if (state is FrontSeatPictureDeleted) {
            context.read<MediaPickerLocked>().setUnlocked();
          } else {
            child = AppUtil.getImage(
              AppImages.svgCarFrontSeat,
              boxHeight * 0.9,
              boxHeight * 0.9,
            );
          }

          return GestureDetector(
            onTap: () {
              final bool isMediaLocked =
                  context.read<MediaPickerLocked>().state;
              if (!isMediaLocked) {
                if (state is FrontSeatPictureLoaded) {
                  AppUtil.showPictureDialog(
                    context: context,
                    title: locale.changePhoto,
                    onCameraTap: () {
                      context
                          .read<FrontSeatPictureCubit>()
                          .takeFrontSeatPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.camera,
                          );
                      Navigator.of(context).pop();
                    },
                    onGalleryTap: () {
                      context
                          .read<FrontSeatPictureCubit>()
                          .takeFrontSeatPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.gallery,
                          );
                      Navigator.of(context).pop();
                    },
                    onDeleteTap: () {
                      context.read<FrontSeatPictureCubit>().deletePicture(
                            deleteFromServer: true,
                            image: state.file,
                            trackId: controller.getAdTrackId,
                          );
                      Navigator.of(context).pop();
                    },
                  );
                } else if (state is FrontSeatPictureLoadFromNetwork) {
                  AppUtil.showPictureDialog(
                    context: context,
                    title: locale.changePhoto,
                    onCameraTap: () {
                      context
                          .read<FrontSeatPictureCubit>()
                          .takeFrontSeatPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.camera,
                          );
                      Navigator.of(context).pop();
                    },
                    onGalleryTap: () {
                      context
                          .read<FrontSeatPictureCubit>()
                          .takeFrontSeatPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.gallery,
                          );
                      Navigator.of(context).pop();
                    },
                    onDeleteTap: () {
                      context.read<FrontSeatPictureCubit>().deleteFromServer(
                            state.image,
                            controller.getAdTrackId,
                          );
                      Navigator.of(context).pop();
                    },
                  );
                } else {
                  AppUtil.showPictureDialog(
                    context: context,
                    title: locale.takePhoto,
                    onCameraTap: () {
                      context
                          .read<FrontSeatPictureCubit>()
                          .takeFrontSeatPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.camera,
                          );
                      Navigator.of(context).pop();
                    },
                    onGalleryTap: () {
                      context
                          .read<FrontSeatPictureCubit>()
                          .takeFrontSeatPicture(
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
                  alignment: Alignment.centerLeft,
                  width: double.infinity,
                  margin: const EdgeInsetsDirectional.only(
                    top: StyleConsts.margin,
                    start: StyleConsts.margin,
                    end: StyleConsts.margin,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        locale.frontSeat,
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
