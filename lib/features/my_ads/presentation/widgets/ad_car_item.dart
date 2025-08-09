import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/confirmation_action.dart';
import '../../../../core/enums/delete_source.dart';
import '../../../../core/enums/new_car_mode.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/verified.dart';
import '../../../car_detail/presentation/pages/car_detail_page.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../new_car/presentation/pages/new_car_page.dart';
import '../../data/models/tag_model.dart';
import '../bloc/delete_ad_bloc.dart';
import 'car_ad_tag_widget.dart';
import 'my_ad_bottom_sheet.dart';

class AdCarItem extends StatelessWidget {
  final int index;
  final VoidCallback onTap;
  final CarAd carAd;
  final CarAdTagWidget tag;
  final Widget? action;

  const AdCarItem({
    Key? key,
    required this.index,
    required this.onTap,
    required this.carAd,
    required this.tag,
    this.action,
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
        padding: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.mediumMargin,
        ),
        decoration: StyleConsts.universalDecoration,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.mediumMargin,
            ),
            child: Column(
              children: <Widget>[
                _UserInfoSection(
                  carAd: carAd,
                  tag: tag,
                  locale: locale,
                  area: carAd.area?.content,
                ),
                _CarImage(
                  mainImage: AppUtil.resizeCarImage(
                    context,
                    carAd.adFiles!.first.imageUrl ?? "",
                  ),
                  roundedScore: carAd.roundedScore as int?,
                  tag: tag,
                  carAd: carAd,
                ),
                _CarName(car: carAd.car, year: carAd.year),
                _SwapTimeAndPrice(carAd: carAd, locale: locale),
                if (carAd.adminMessage != null &&
                    carAd.adminMessage!.isNotEmpty &&
                    carAd.status != 1 &&
                    carAd.status != 2)
                  _SystemMessageCard(carAd: carAd, action: action),
                if (action != null) action!
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CarName extends StatelessWidget {
  final Car? car;
  final num? year;
  const _CarName({
    Key? key,
    required this.car,
    required this.year,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.padding,
      ),
      child: Row(
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
            ),
            child: Text(
              '${car!.brandName ?? 'N/A'} ${car!.model ?? 'N/A'} - ${year ?? 'N/A'}',
              style: TextStyles.textMediumBold,
            ),
          ),
        ],
      ),
    );
  }
}

class _SwapTimeAndPrice extends StatelessWidget {
  final CarAd carAd;
  final AppLocalizations? locale;
  const _SwapTimeAndPrice({
    Key? key,
    required this.carAd,
    required this.locale,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            carAd.fromToDates!.isNotEmpty
                ? carAd.fromToDates!.length == 1
                    ? _getDateString(
                        locale!,
                        carAd.fromToDates![0].from,
                        carAd.fromToDates![0].to,
                      )
                    : locale!.selectedDates
                : carAd.availabilityDate == 1
                    ? locale!.allDays
                    : locale!.availableWeekends,
            style: TextStyles.textSmall,
          ),
          if (carAd.status == 1)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (carAd.carClass != null)
                  Row(
                    children: [
                      Text(
                        '${AppLocalizations.of(context)!.className} ',
                        style: TextStyles.textSmall,
                      ),
                      Container(
                        width: 19,
                        height: 19,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.accentColor,
                        ),
                        child: Center(
                          child: Text(
                            (carAd.carClass!.className ?? '-')
                                .replaceAll("Class ", ""),
                            style: TextStyles.textSmallBold
                                .copyWith(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            )
          else
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Container(
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.padding,
                  ),
                  child: Text(
                    locale!.yourAdWillBeReviewedShortly,
                    style: TextStyles.textSmall,
                    textAlign: TextAlign.start,
                  ),
                ),
              ),
            )
        ],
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

class _SystemMessageCard extends StatelessWidget {
  final CarAd carAd;
  final Widget? action;
  const _SystemMessageCard({
    Key? key,
    required this.carAd,
    required this.action,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(
        bottom: action != null ? StyleConsts.padding : 0,
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
          side: BorderSide(
            width: 1,
            color: Colors.black.withOpacity(0.03),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(StyleConsts.borderRadius),
                  topRight: Radius.circular(StyleConsts.borderRadius),
                ),
                color: AppColors.systemMsgBackgroundColor,
              ),
              child: Text(
                AppLocalizations.of(context)!.swappy,
                style: TextStyles.textMediumBold.copyWith(
                  color: AppColors.accentColor,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsetsDirectional.only(
                top: 6,
                bottom: 6,
                start: StyleConsts.mediumMargin,
                end: StyleConsts.mediumMargin,
              ),
              child: Text(
                carAd.adminMessage!,
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _CarImage extends StatelessWidget {
  final String? mainImage;
  final int? roundedScore;
  final CarAdTagWidget tag;
  final CarAd carAd;

  const _CarImage({
    Key? key,
    required this.mainImage,
    required this.roundedScore,
    required this.carAd,
    required this.tag,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsetsDirectional.only(
            bottom: StyleConsts.padding,
          ),
          color: Colors.transparent,
          child: Container(
            width: double.maxFinite,
            decoration: const BoxDecoration(color: Colors.transparent),
            child: ClipRRect(
              borderRadius: BorderRadius.zero,
              child: mainImage != null
                  ? CustomImage(
                      imageUrl: mainImage!,
                      placeHolder: Image.asset(
                        AppImages.mainPlaceholder,
                        fit: BoxFit.cover,
                      ),
                    )
                  : Image.asset(
                      AppImages.mainPlaceholder,
                      fit: BoxFit.cover,
                    ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Column(
                children: [
                  if (carAd.isHibernate == null ||
                      (carAd.isHibernate != null && !carAd.isHibernate!))
                    Container(
                      margin: const EdgeInsetsDirectional.only(
                        top: StyleConsts.mediumMargin,
                        start: StyleConsts.mediumMargin,
                      ),
                      child: tag,
                    ),
                  if (carAd.isHibernate != null && carAd.isHibernate!)
                    Container(
                      margin: const EdgeInsetsDirectional.only(
                        top: StyleConsts.mediumMargin,
                        start: StyleConsts.mediumMargin,
                      ),
                      child: CarAdTagWidget(
                        title: AppLocalizations.of(context)!.deactivated,
                        color: AppColors.orangeColor,
                      ),
                    )
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _UserInfoSection extends StatelessWidget {
  final CarAd carAd;
  final CarAdTagWidget tag;
  final AppLocalizations? locale;
  final String? area;
  const _UserInfoSection({
    Key? key,
    required this.carAd,
    required this.tag,
    required this.locale,
    required this.area,
  }) : super(key: key);

  @override
  Widget build(BuildContext pContext) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.padding,
        end: StyleConsts.margin,
      ),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
            ),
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
                        carAd.user!.profileImageAddress ?? "",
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
                Verified(verified: AppUtil.isUserVerified(carAd.user)),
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
                children: [
                  Text(
                    carAd.user!.fullName!,
                    style: TextStyles.textMediumBold,
                  ),
                  const SizedBox(height: StyleConsts.textMargin),
                  RichText(
                    text: TextSpan(
                      text: AppLocalizations.of(pContext)!.stockholmCity,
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
          IconButton(
            onPressed: () => showAdActionsBottomSheet(pContext),
            icon: const CustomIcon(icon: AppIcons.menuDot),
          ),
        ],
      ),
    );
  }

  void showAdActionsBottomSheet(BuildContext pContext) {
    showMaterialModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: pContext,
      builder: (context) => MyAdBottomSheet(
        index: 0,
        isHibernate: carAd.isHibernate,
        onTapOne: () {
          final TagModel tagItem = TagModel(
            tagTitle: tag,
            infoTitle: locale!.swappy,
            infoDetail: carAd.adminMessage,
          );
          List<Object?> listOfObjs = [
            carAd,
            tagItem,
            null,
          ];
          Navigator.of(context).pop();
          Navigator.of(context).pushNamed(
            CarDetailPage.routeName,
            arguments: listOfObjs,
          );
        },
        onTapTwo: () {
          // ! ADD UPDATE CONTROLS
          Navigator.of(context).pop();
          controller.updateAdTrackId(carAd.id);
          Navigator.of(context).pushNamed(
            NewCarPage.routeName,
            arguments: NewCarMode.editAd,
          );
        },
        onTapThree: () {
          Navigator.of(context).pop();

          AppUtil.showConfirmBottomSheet(
            context,
            confirmationAction: ConfirmationAction.delete,
            title: locale!.deleteAd,
            message: locale!.areYouSureYouWantToDeleteThisAd,
            yesTitle: locale!.delete,
            noTitle: locale!.back,
            yesAction: () {
              AppUtil.showLoading(pContext);
              BlocProvider.of<DeleteAdBloc>(
                pContext,
                listen: false,
              ).add(PostDeleteAdEvent(
                locale,
                carAd.id,
                DeleteSource.myAds,
              ));
            },
            noAction: () {},
          );
        },
        onTapHibernate: () {
          // Activate or deactivate ad
          Navigator.of(context).pop();

          AppUtil.showConfirmBottomSheet(
            context,
            confirmationAction: carAd.isHibernate != null
                ? carAd.isHibernate!
                    ? ConfirmationAction.confirm
                    : ConfirmationAction.hibernate
                : ConfirmationAction.hibernate,
            title: carAd.isHibernate != null
                ? carAd.isHibernate!
                    ? locale!.activateAd
                    : locale!.deactivateAd
                : locale!.deactivateAd,
            message: carAd.isHibernate != null
                ? carAd.isHibernate!
                    ? locale!.areYouSureYouWantToActivateAd
                    : locale!.areYouSureYouWantToActivateAdIfSo
                : locale!.areYouSureYouWantToActivateAdIfSo,
            yesTitle: carAd.isHibernate != null
                ? carAd.isHibernate!
                    ? locale!.activate
                    : locale!.deactivate
                : locale!.deactivate,
            noTitle: locale!.back,
            yesAction: () {
              AppUtil.showLoading(pContext);
              BlocProvider.of<DeleteAdBloc>(
                pContext,
                listen: false,
              ).add(PutHibernateAdEvent(
                locale,
                carAd.id,
                carAd.isHibernate != null
                    ? carAd.isHibernate!
                        ? false
                        : true
                    : true,
              ));
            },
            noAction: () {},
          );
        },
      ),
    );
  }
}
