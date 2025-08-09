import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:swappy/core/util/app_util.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../home/domain/entities/car_ad.dart';
import 'car_video_player.dart';

class VideoCard extends StatelessWidget {
  const VideoCard({
    Key? key,
    required this.carAd,
  }) : super(key: key);

  final CarAd? carAd;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      height: 72,
      margin: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.margin,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      padding: const EdgeInsetsDirectional.only(bottom: StyleConsts.margin),
      decoration: StyleConsts.universalDecoration,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.margin,
              end: StyleConsts.mediumMargin,
              start: StyleConsts.mediumMargin,
            ),
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      locale.video,
                      style: TextStyles.textMediumBold,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      locale.playVideoOfThisCar,
                      style: TextStyles.textSmall.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                    )
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      barrierColor: Colors.black,
                      builder: (context) => CarVideoPlayer(
                        carAd!.video,
                      ),
                    ).then((value) {});
                  },
                  child: Stack(
                    children: [
                      Container(
                        width: 72,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: CustomImage(
                            imageUrl: AppUtil.resizeCarImage(
                              context,
                              carAd?.adFiles?.first.imageUrl ?? "",
                            ),
                            placeHolder: Image.asset(
                              AppImages.mainPlaceholder,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const Positioned.fill(
                        child: Align(
                          alignment: Alignment.center,
                          child: CustomIcon(
                            icon: AppIcons.play,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
