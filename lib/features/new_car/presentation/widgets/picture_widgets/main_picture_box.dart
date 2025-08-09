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
import '../../cubit/media_cubits/main_picture_cubit.dart';
import '../../cubit/media_cubits/media_picker_locked.dart';

class MainPictureBox extends StatelessWidget {
  const MainPictureBox({
    Key? key,
    required this.locale,
  }) : super(key: key);

  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context).size;
    double? mainImageWidth = double.infinity;
    double? mainImageHeight = (mediaQuery.width - 24) / 1.78;

    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: BlocConsumer<MainPictureCubit, MainPictureState>(
        listener: (context, state) {
          if (state is MainPictureError) {
            context.read<MediaPickerLocked>().setUnlocked();
            AppUtil.showToast(
              AppUtil.captureErrorMessage(context, state.captureError),
            );
          }
        },
        builder: (context, state) {
          Widget child = Text(
            locale.angularFrontDetail,
            style: TextStyles.textSmall,
          );

          if (state is MainPictureLoading) {
            context.read<MediaPickerLocked>().setLocked();
            child = Text(
              locale.loading,
              style: TextStyles.textSmall,
            );
          } else if (state is MainPictureLoaded) {
            context.read<MediaPickerLocked>().setUnlocked();

            return GestureDetector(
              onTap: () {
                final bool isMediaLocked =
                    context.read<MediaPickerLocked>().state;

                if (!isMediaLocked) {
                  AppUtil.showPictureDialog(
                    context: context,
                    title: locale.changePhoto,
                    onCameraTap: () {
                      context.read<MainPictureCubit>().takeMainPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.camera,
                          );
                    },
                    onGalleryTap: () {
                      context.read<MainPictureCubit>().takeMainPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.gallery,
                          );
                    },
                  );
                }
              },
              child: _MainPictureFromMemory(
                  mainImageHeight: mainImageHeight,
                  mainImageWidth: mainImageWidth,
                  locale: locale,
                  state: state),
            );
          } else if (state is MainPictureLoadFromNetwork) {
            context.read<MediaPickerLocked>().setUnlocked();
            return GestureDetector(
              onTap: () {
                final bool isMediaLocked =
                    context.read<MediaPickerLocked>().state;

                if (!isMediaLocked) {
                  AppUtil.showPictureDialog(
                    context: context,
                    title: locale.changePhoto,
                    onCameraTap: () {
                      Navigator.of(context).pop();
                      context.read<MainPictureCubit>().takeMainPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.camera,
                          );
                    },
                    onGalleryTap: () {
                      Navigator.of(context).pop();
                      context.read<MainPictureCubit>().takeMainPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.gallery,
                          );
                    },
                  );
                }
              },
              child: _MainPictureFromNetwork(
                  mainImageHeight: mainImageHeight,
                  mainImageWidth: mainImageWidth,
                  locale: locale,
                  state: state),
            );
          } else if (state is MainPictureDeleted) {
            context.read<MediaPickerLocked>().setUnlocked();
          } else {
            child = Text(
              locale.angularFrontDetail,
              style: TextStyles.textSmall,
            );
          }

          return GestureDetector(
            onTap: () {
              final bool isMediaLocked =
                  context.read<MediaPickerLocked>().state;
              if (!isMediaLocked) {
                if (state is MainPictureLoaded) {
                  AppUtil.showPictureDialog(
                    context: context,
                    title: locale.changePhoto,
                    onCameraTap: () {
                      Navigator.of(context).pop();
                      context.read<MainPictureCubit>().takeMainPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.camera,
                          );
                    },
                    onGalleryTap: () {
                      Navigator.of(context).pop();
                      context.read<MainPictureCubit>().takeMainPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.gallery,
                          );
                    },
                  );
                } else {
                  AppUtil.showPictureDialog(
                    context: context,
                    title: locale.takePhoto,
                    onCameraTap: () {
                      Navigator.of(context).pop();
                      context.read<MainPictureCubit>().takeMainPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.camera,
                          );
                    },
                    onGalleryTap: () {
                      Navigator.of(context).pop();
                      context.read<MainPictureCubit>().takeMainPicture(
                            context,
                            controller.getAdTrackId,
                            ImageSource.gallery,
                          );
                    },
                  );
                }
              }
            },
            child: Column(
              children: [
                Container(
                  decoration: StyleConsts.boxBorder,
                  margin: const EdgeInsetsDirectional.only(
                      top: StyleConsts.mediumMargin),
                  padding: const EdgeInsets.all(10),
                  height: mainImageHeight,
                  width: mainImageWidth,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        margin: const EdgeInsets.symmetric(
                          vertical: 8.0,
                        ),
                        child: AppUtil.getImage(
                          AppImages.svgCarMain,
                          mediaQuery.width < 800
                              ? mediaQuery.width / 2.75
                              : 115,
                          mediaQuery.width < 800 ? mediaQuery.width / 4 : 80,
                        ),
                      ),
                      Container(
                          margin: const EdgeInsetsDirectional.only(top: 0),
                          child: child),
                      Text(
                        locale.mainPicture,
                        style: TextStyles.textSmall
                            .copyWith(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.margin,
                    end: StyleConsts.margin,
                    top: StyleConsts.margin,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            locale.angularFront,
                            style: TextStyles.textSmallBold,
                          ),
                          Text(
                            ' *',
                            style: TextStyles.textSmallBold.copyWith(
                              color: AppColors.colorRed,
                            ),
                          ),
                        ],
                      ),
                      if (state is MainPictureLoaded)
                        Text(
                          locale.changePhoto,
                          style: TextStyles.textExtraSmallBold,
                        )
                      else
                        Text(
                          locale.takePhoto,
                          style: TextStyles.textExtraSmallBold,
                        )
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

class _MainPictureFromMemory extends StatelessWidget {
  const _MainPictureFromMemory({
    Key? key,
    required double? mainImageHeight,
    required double? mainImageWidth,
    required AppLocalizations? locale,
    required this.state,
  })  : _mainImageHeight = mainImageHeight,
        _mainImageWidth = mainImageWidth,
        _locale = locale,
        super(key: key);

  final double? _mainImageHeight;
  final double? _mainImageWidth;
  final AppLocalizations? _locale;
  final MainPictureLoaded state;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: StyleConsts.boxBorder,
          margin:
              const EdgeInsetsDirectional.only(top: StyleConsts.mediumMargin),
          height: _mainImageHeight,
          width: _mainImageWidth,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
            child: Image.memory(
              state.file!,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsetsDirectional.only(
            start: StyleConsts.margin,
            end: StyleConsts.margin,
            top: StyleConsts.margin,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    _locale!.angularFront,
                    style: TextStyles.textSmallBold,
                  ),
                  Text(
                    ' *',
                    style: TextStyles.textSmallBold.copyWith(
                      color: AppColors.colorRed,
                    ),
                  ),
                ],
              ),
              Text(
                _locale!.changePhoto,
                style: TextStyles.textExtraSmallBold,
              )
            ],
          ),
        ),
      ],
    );
  }
}

class _MainPictureFromNetwork extends StatelessWidget {
  const _MainPictureFromNetwork({
    Key? key,
    required double? mainImageHeight,
    required double? mainImageWidth,
    required AppLocalizations? locale,
    required this.state,
  })  : _mainImageHeight = mainImageHeight,
        _mainImageWidth = mainImageWidth,
        _locale = locale,
        super(key: key);

  final double? _mainImageHeight;
  final double? _mainImageWidth;
  final AppLocalizations? _locale;
  final MainPictureLoadFromNetwork state;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: StyleConsts.boxBorder,
          margin:
              const EdgeInsetsDirectional.only(top: StyleConsts.mediumMargin),
          height: _mainImageHeight,
          width: _mainImageWidth,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
            child: CustomImage(
              imageUrl: state.image!,
              placeHolder: Image.asset(
                AppImages.mainPlaceholder,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        Container(
          margin: const EdgeInsetsDirectional.only(
            start: StyleConsts.margin,
            end: StyleConsts.margin,
            top: StyleConsts.margin,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    _locale!.angularFront,
                    style: TextStyles.textSmallBold,
                  ),
                  Text(
                    ' *',
                    style: TextStyles.textSmallBold.copyWith(
                      color: AppColors.colorRed,
                    ),
                  ),
                ],
              ),
              Text(
                _locale!.changePhoto,
                style: TextStyles.textExtraSmallBold,
              )
            ],
          ),
        ),
      ],
    );
  }
}
