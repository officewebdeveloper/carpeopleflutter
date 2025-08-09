import 'package:flutter/material.dart';
// import 'package:flutter_animated_dialog/flutter_animated_dialog.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../core/app_constants/app_consts.dart';
import '../../../../../core/colors/app_colors.dart';
import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/styles/text_styles.dart';
import '../../../../../core/util/app_util.dart';
import '../../cubit/media_cubits/car_video_cubit.dart';
import '../../cubit/media_cubits/media_picker_locked.dart';
import '../video_player_widget.dart';

class VideoBox extends StatelessWidget {
  const VideoBox({
    Key? key,
    required this.locale,
    required this.mediaQuery,
    required this.boxHeight,
  }) : super(key: key);

  final AppLocalizations locale;
  final Size mediaQuery;
  final double boxHeight;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocConsumer<CarVideoCubit, CarVideoState>(
        listener: (context, state) {
          if (state is CarVideoError) {
            context.read<MediaPickerLocked>().setUnlocked();
            AppUtil.showToast(
              AppUtil.captureErrorMessage(context, state.captureError),
            );
          }
        },
        builder: (context, state) {
          Widget child = Icon(
            MdiIcons.youtube,
            color: const Color(0xff5A5D69),
            size: mediaQuery.width < 800 ? mediaQuery.width / 8 : 40,
          );
          Widget takeVideo = Material(
            color: Colors.transparent,
            child: InkWell(
              child: Text(
                locale.takeVideo,
                style: TextStyles.textExtraSmallBold,
              ),
            ),
          );
          if (state is CarVideoLoading) {
            context.read<MediaPickerLocked>().setLocked();
            child = Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  locale.compressingVideo,
                  style: TextStyles.textSmall
                      .copyWith(color: AppColors.textSubtitleColor),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(top: 4),
                  height: 20,
                  width: 20,
                  child: const CircularProgressIndicator(
                    valueColor:
                        AlwaysStoppedAnimation<Color>(AppColors.accentColor),
                  ),
                ),
              ],
            );
          } else if (state is CarVideoLoaded) {
            context.read<MediaPickerLocked>().setUnlocked();
            takeVideo = Material(
              color: Colors.transparent,
              child: InkWell(
                child: Text(
                  locale.deleteVideo,
                  style: TextStyles.textExtraSmallBold,
                ),
              ),
            );
            child = GestureDetector(
              onTap: () {
                showDialog(
                  // curve: Curves.linear,
                  // duration: const Duration(milliseconds: 200),
                  // animationType: DialogTransitionType.fade,
                  context: context,
                  barrierColor: Colors.black,
                  barrierDismissible: false,
                  builder: (context) => VideoPlayerWidget(
                    filePath: state.filePath ?? "",
                  ),
                );
              },
              child: Stack(
                children: [
                  Container(
                    width: double.maxFinite,
                    height: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(StyleConsts.borderRadius),
                      color: Colors.black,
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Icon(
                      MdiIcons.play,
                      color: Colors.white,
                      size: 28,
                    ),
                  )
                ],
              ),
            );
          } else if (state is CarVideoThumbnailLoadFromNetwork) {
            context.read<MediaPickerLocked>().setUnlocked();
            takeVideo = Material(
              color: Colors.transparent,
              child: InkWell(
                child: Text(
                  locale.deleteVideo,
                  style: TextStyles.textExtraSmallBold,
                ),
              ),
            );
            child = GestureDetector(
              onTap: () {
                showDialog(
                  // curve: Curves.linear,
                  // duration: const Duration(milliseconds: 200),
                  // animationType: DialogTransitionType.fade,
                  context: context,
                  builder: (context) => VideoPlayerWidget(
                    filePath: state.videoUrl!,
                  ),
                );
              },
              child: Stack(
                children: [
                  Container(
                    width: double.maxFinite,
                    height: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(StyleConsts.borderRadius),
                      color: Colors.black,
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Icon(
                      MdiIcons.play,
                      color: Colors.white,
                      size: 28,
                    ),
                  )
                ],
              ),
            );
          } else {
            child = Icon(
              MdiIcons.youtube,
              color: const Color(0xff5A5D69),
              size: mediaQuery.width < 800 ? mediaQuery.width / 8 : 40,
            );
          }

          return GestureDetector(
            onTap: () {
              final bool isMediaLocked =
                  context.read<MediaPickerLocked>().state;
              if (!isMediaLocked) {
                if (state is CarVideoLoaded ||
                    state is CarVideoThumbnailLoadFromNetwork) {
                  if (state is CarVideoThumbnailLoadFromNetwork) {
                    context.read<CarVideoCubit>().deleteVideoInitial();
                  } else {
                    context.read<CarVideoCubit>().deleteVideo();
                  }
                } else {
                  AppUtil.showPictureDialog(
                    context: context,
                    title: locale.takeVideo,
                    onCameraTap: () {
                      context
                          .read<CarVideoCubit>()
                          .takeVideo(ImageSource.camera);
                      Navigator.of(context).pop();
                    },
                    onGalleryTap: () {
                      context
                          .read<CarVideoCubit>()
                          .takeVideo(ImageSource.gallery);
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
                  child: Stack(children: [
                    Center(
                      child: child,
                    ),
                    if (state is CarVideoInitial ||
                        state is CarVideoDeleted ||
                        state is CarVideoError)
                      Align(
                        alignment: AlignmentDirectional.topEnd,
                        child: Container(
                          margin:
                              const EdgeInsetsDirectional.only(top: 6, end: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 1),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7),
                            color: const Color(0xff000000).withOpacity(0.05),
                          ),
                          child: Text(
                            kIsWeb ? locale.max50MB : locale.max60s,
                            style: TextStyles.textExtraSmallBold,
                          ),
                        ),
                      )
                  ]),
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
                        locale.video,
                        style: TextStyles.textSmallBold,
                      ),
                      Container(
                        child: takeVideo,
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
