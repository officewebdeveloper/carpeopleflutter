import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/verified.dart';
import '../../../new_car/presentation/widgets/user_info_bottom_sheet.dart';
import '../../../profile/domain/entities/user.dart';
import '../../../profile/presentation/pages/view_profile_page.dart';
import '../../domain/entities/car_ad.dart';
import 'default_car_item.dart';

class CarItem extends StatelessWidget {
  final CarAd carAd;
  final bool? disableOnProfileClick;
  final VoidCallback onItemTap;
  final bool hideDots;
  final DefaultCarItem? defaultCarItem;
  final bool showProfile;

  const CarItem({
    Key? key,
    required this.carAd,
    required this.onItemTap,
    required this.defaultCarItem,
    this.disableOnProfileClick,
    this.hideDots = false,
    this.showProfile = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Align(
      child: Container(
        width: double.infinity,
        margin: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.margin,
          start: StyleConsts.margin,
          end: StyleConsts.margin,
        ),
        decoration: StyleConsts.defaultDecoration,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onItemTap,
          child: Container(
            margin: EdgeInsetsDirectional.only(
              top: showProfile ? StyleConsts.mediumMargin : 0,
            ),
            child: Column(
              children: <Widget>[
                if (showProfile)
                  GestureDetector(
                    onTap: () {
                      if (disableOnProfileClick == null &&
                          carAd.user!.id != controller.getUserId) {
                        Navigator.of(context).pushNamed(
                          ViewProfilePage.routeName,
                          arguments: carAd.user,
                        );
                      }
                    },
                    child: _UserInfoSection(
                      user: carAd.user,
                      hideDots:
                          carAd.user!.id == controller.getUserId || hideDots,
                      disableOnProfileClick: disableOnProfileClick,
                      area: carAd.area?.content,
                    ),
                  ),
                Container(
                  margin: const EdgeInsetsDirectional.only(bottom: 12),
                  child: Card(
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(0)),
                    elevation: 0,
                    child: Container(
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(0),
                        color: Colors.transparent,
                      ),
                      child: ClipRRect(
                        borderRadius: showProfile
                            ? BorderRadius.zero
                            : const BorderRadius.only(
                                topRight: Radius.circular(
                                  StyleConsts.borderRadius,
                                ),
                                topLeft: Radius.circular(
                                  StyleConsts.borderRadius,
                                ),
                              ),
                        child: CustomImage(
                          imageUrl: carAd.adFiles!.isNotEmpty
                              ? AppUtil.resizeCarImage(
                                  context,
                                  carAd.adFiles!.first.imageUrl!,
                                )
                              : "",
                          placeHolder: Image.asset(
                            AppImages.mainPlaceholder,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    bottom: 8,
                  ),
                  child: Row(
                    children: <Widget>[
                      const SizedBox(width: StyleConsts.mediumMargin),
                      _PriceWidget(
                        carAd: carAd,
                        defaultCarItem: defaultCarItem,
                        locale: locale,
                      ),
                    ],
                  ),
                ),
                Column(
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        const SizedBox(width: StyleConsts.mediumMargin),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Text(
                                '${carAd.car!.brandName ?? 'N/A'} ${carAd.car!.model ?? 'N/A'} ${carAd.year ?? 'N/A'}',
                                textAlign: TextAlign.justify,
                                style: TextStyles.textSmallBold
                                    .copyWith(fontSize: 11),
                              ),
                              Text(
                                carAd.fromToDates!.isNotEmpty
                                    ? carAd.fromToDates!.length == 1
                                        ? _getDateString(
                                            locale!,
                                            carAd.fromToDates![0].from,
                                            carAd.fromToDates![0].to)
                                        : locale!.selectedDates
                                    : carAd.availabilityDate == 1
                                        ? locale!.allDays
                                        : locale!.availableWeekends,
                                style: TextStyles.textSmallBold
                                    .copyWith(fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: StyleConsts.mediumMargin),
                      ],
                    ),
                    const SizedBox(height: StyleConsts.mediumMargin)
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getDateString(
      AppLocalizations locale, DateTime? firstDate, DateTime? lastDate) {
    if (firstDate != null && lastDate != null) {
      if (firstDate.month == lastDate.month) {
        return '${firstDate.day} to ${lastDate.day} ${TimeUtil.getMonthName(locale, lastDate.month)}';
      } else {
        return '${firstDate.day} ${TimeUtil.getMonthName(locale, firstDate.month)} to ${lastDate.day} ${TimeUtil.getMonthName(locale, lastDate.month)}';
      }
    } else {
      return 'N/A';
    }
  }
}

class _PriceWidget extends StatelessWidget {
  const _PriceWidget({
    Key? key,
    required this.carAd,
    required this.defaultCarItem,
    required this.locale,
  }) : super(key: key);

  final CarAd carAd;
  final DefaultCarItem? defaultCarItem;
  final AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    if (carAd.user!.id != controller.getUserId) {
      if (defaultCarItem != null) {
        if (defaultCarItem!.isPriced) {
          if (carAd.dailyIncome != null) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  carAd.dailyIncome == 0
                      ? locale!.free
                      : '${carAd.dailyIncome! >= 0 ? locale!.earn : locale!.swappingFor} ${locale!.currency} ${carAd.dailyIncome!.abs()} / ${locale!.eDay}',
                  style: TextStyles.textMediumBold.copyWith(
                    color: AppColors.accentColor,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 22)
              ],
            );
          } else {
            return Row(
              children: <Widget>[
                Text(
                  locale!.addCarToSeeFee,
                  style: TextStyles.textMediumBold.copyWith(
                    color: AppColors.accentColor,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 22)
              ],
            );
          }
        } else {
          return Row(
            children: <Widget>[
              Text(
                locale!.feeWillShowAfterCarReview,
                style: TextStyles.textMediumBold.copyWith(
                  color: AppColors.accentColor,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 22)
            ],
          );
        }
      } else {
        return Row(
          children: <Widget>[
            Text(
              locale!.addCarToSeeFee,
              style: TextStyles.textMediumBold.copyWith(
                color: AppColors.accentColor,
                fontSize: 16,
              ),
            ),
            const SizedBox(width: 22)
          ],
        );
      }
    } else {
      return Row(
        children: <Widget>[
          Text(
            locale!.yourCar,
            style: TextStyles.textMediumBold.copyWith(
              color: AppColors.accentColor,
              fontSize: 16,
            ),
          ),
          const SizedBox(width: 22)
        ],
      );
    }
  }
}

class _UserInfoSection extends StatelessWidget {
  final User? user;
  final bool hideDots;
  final bool? disableOnProfileClick;
  final String? area;
  const _UserInfoSection({
    Key? key,
    required this.user,
    this.hideDots = false,
    required this.disableOnProfileClick,
    required this.area,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.padding,
        end: StyleConsts.margin,
      ),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsetsDirectional.only(
                start: StyleConsts.mediumMargin),
            width: 48,
            child: Stack(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.black.withOpacity(0.1),
                    ),
                  ),
                  child: ClipOval(
                    child: CustomImage(
                      imageUrl: AppUtil.resizeProfileImage(
                        48,
                        user!.profileImageAddress ?? "",
                      ),
                      width: 48,
                      height: 48,
                      placeHolder: Image.asset(
                        AppImages.placeHolder,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Verified(verified: AppUtil.isUserVerified(user)),
              ],
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsetsDirectional.only(
                start: StyleConsts.padding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    user!.fullName!,
                    style: TextStyles.textMediumBold,
                  ),
                  const SizedBox(height: StyleConsts.textMargin),
                  RichText(
                    text: TextSpan(
                      text: AppLocalizations.of(context)!.stockholmCity,
                      style: TextStyles.textSmall.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                      children: [
                        TextSpan(
                          text: area != null ? "/$area" : "",
                          style: TextStyles.textSmall.copyWith(
                            color: AppColors.textSubtitleColor,
                          ),
                        ),
                      ],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
          if (hideDots == false)
            IconButton(
              onPressed: () {
                // ! SHOW INFO BOTTOMSHEET

                showMaterialModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return UserInfoBottomSheet(
                      user,
                      showViewProfile:
                          disableOnProfileClick == null ? null : false,
                    );
                  },
                  backgroundColor: Colors.transparent,
                );
              },
              icon: const CustomIcon(
                icon: AppIcons.menuDot,
              ),
            )
        ],
      ),
    );
  }
}
