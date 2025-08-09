import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/custom_rating_bar.dart';
import '../../../../core/widgets/verified.dart';
import '../../domain/entities/user.dart';

class ViewUserInfoCard extends StatelessWidget {
  const ViewUserInfoCard({
    Key? key,
    required User? user,
  })  : _user = user,
        super(key: key);

  final User? _user;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    final numberOfSwappedCars = _user!.numberOfSwappedCars ?? 0;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
      child: CustomCard(
        width: double.infinity,
        bottomPadding: StyleConsts.mediumMargin,
        bottomMargin: 0,
        topMargin: StyleConsts.margin,
        decoration: StyleConsts.universalDecoration,
        children: [
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Stack(
                      children: [
                        Container(
                          width: 62,
                          height: 62,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.black.withOpacity(0.1),
                            ),
                          ),
                          child: ClipOval(
                            child: CustomImage(
                              imageUrl: AppUtil.resizeProfileImage(
                                62,
                                _user!.profileImageAddress ?? "",
                              ),
                              placeHolder: Image.asset(
                                AppImages.placeHolder,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Verified(
                          verified: AppUtil.isUserVerified(_user),
                          iconSize: 20,
                          end: 0,
                        ),
                      ],
                    ),
                    Container(
                      margin: const EdgeInsetsDirectional.only(
                        start: StyleConsts.padding,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _user!.fullName!,
                            style: TextStyles.textMediumBold,
                          ),
                          Row(
                            children: [
                              if (numberOfSwappedCars > 0)
                                Text(
                                  "$numberOfSwappedCars ${locale!.swap}",
                                  style: TextStyles.textSmall.copyWith(
                                    color: AppColors.textSubtitleColor,
                                  ),
                                ),
                              if (numberOfSwappedCars > 0)
                                Container(
                                  width: 4,
                                  height: 4,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: StyleConsts.textMargin,
                                  ),
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.textSubtitleColor,
                                  ),
                                ),
                              Text(
                                "${locale!.joined} ${TimeUtil.getJoinTime(locale, _user!.created!)}",
                                style: TextStyles.textSmall.copyWith(
                                  color: AppColors.textSubtitleColor,
                                ),
                              ),
                            ],
                          ),
                          if (_user!.score != null && _user!.score != 0)
                            CustomRatingBar(
                              rating: _user!.score != null
                                  ? _user!.score!.round()
                                  : 0,
                              hollowColor: AppColors.starDeactiveColor,
                              filledColor: AppColors.starColor,
                              size: 12,
                            )
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (_user!.bio != null && _user!.bio!.isNotEmpty)
            const CustomDivider(
              verticalMargin:
                  VerticalMargin.symmetric(margin: StyleConsts.padding),
            ),
          if (_user!.bio != null && _user!.bio!.isNotEmpty)
            Container(
              margin: const EdgeInsetsDirectional.only(
                start: StyleConsts.mediumMargin,
                end: StyleConsts.mediumMargin,
              ),
              child: Text(
                _user!.bio!,
                style: TextStyles.textMedium
                    .copyWith(color: AppColors.textSubtitleColor),
              ),
            ),
        ],
      ),
    );
  }
}
