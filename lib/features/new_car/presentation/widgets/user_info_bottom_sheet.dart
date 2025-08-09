import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:universal_platform/universal_platform.dart';
// ignore: depend_on_referenced_packages
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/custom_rating_bar.dart';
import '../../../../core/widgets/verified.dart';
import '../../../chat/data/models/chat_data_model.dart';
import '../../../chat/presentation/pages/chat_page.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../profile/domain/entities/user.dart';
import '../../../profile/presentation/pages/view_profile_page.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../../swap_detail/presentation/pages/swap_detail_page.dart';

class UserInfoBottomSheet extends StatelessWidget {
  final User? user;
  final CarAd? carAd;
  final bool? showViewProfile;
  final bool? showSwapInfo;
  final bool? isInViewProfile;
  final SwapRequest? swapRequest;

  const UserInfoBottomSheet(
    this.user, {
    Key? key,
    this.showViewProfile,
    this.showSwapInfo,
    this.carAd,
    this.isInViewProfile,
    this.swapRequest,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return WillPopScope(
      onWillPop: AppUtil.onBottomSheetBackPressed,
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            GestureDetector(
              onTap: () => onInfoTitleTap(context),
              child: _UserInfoCard(user: user, context: context),
            ),
            _ActionsCard(
              user: user,
              showSwapInfo: showSwapInfo,
              swapRequest: swapRequest,
              showViewProfile: showViewProfile,
              viewProfileTap: viewProfileTap,
              onCallTap: onCallTap,
              onSmsTap: onSmsTap,
              onChatTap: onChatTap,
            ),
            _CancelCard(context: context, locale: locale)
          ],
        ),
      ),
    );
  }

  void onInfoTitleTap(BuildContext context) {
    if (isInViewProfile == null) {
      Navigator.of(context).pop();
      Navigator.of(context).pushNamed(
        ViewProfilePage.routeName,
        arguments: carAd != null ? carAd!.user : user,
      );
    }
  }

  void viewProfileTap(BuildContext context) {
    Navigator.of(context).pop();
    Navigator.of(context).pushNamed(
      ViewProfilePage.routeName,
      arguments: carAd != null ? carAd!.user : user,
    );
  }

  void onSmsTap(BuildContext context) {
    if (UniversalPlatform.isIOS) {
      _launchURL('sms:${AppUtil.iosFormattedNumber(user!.phoneNumber!)}');
    } else if (UniversalPlatform.isAndroid) {
      _launchURL('sms:${user!.phoneNumber}');
    } else {
      FlutterClipboard.copy('${user!.phoneNumber}').then((value) {
        Navigator.of(context).pop();
        AppUtil.showToast(
          '${user!.phoneNumber} ${AppLocalizations.of(context)!.copiedToClipBoard}',
        );
      });
    }
  }

  void onChatTap(BuildContext context) {
    Navigator.of(context).pushNamed(
      ChatPage.routeName,
      arguments: ChatDataModel(
        username: user!.fullName!,
        userImage: user!.profileImageAddress!,
        chatId: FirebaseUtil.getChatId(
          FirebaseUtil.auth.currentUser!.uid,
          user!.firebaseUID ?? '',
        ),
        userId: user!.firebaseUID ?? '',
        myId: FirebaseUtil.auth.currentUser!.uid,
        userUUID: user!.id!,
        myUUID: controller.getUserId,
      ),
    );
  }

  void onCallTap(BuildContext context) {
    if (UniversalPlatform.isIOS) {
      _launchURL('tel:${AppUtil.iosFormattedNumber(user!.phoneNumber!)}');
    } else if (UniversalPlatform.isAndroid) {
      _launchURL('tel:${user!.phoneNumber}');
    } else {
      FlutterClipboard.copy('${user!.phoneNumber}').then((value) {
        Navigator.of(context).pop();
        AppUtil.showToast(
          '${user!.phoneNumber} ${AppLocalizations.of(context)!.copiedToClipBoard}',
        );
      });
    }
  }

  void _launchURL(String url) async => await canLaunchUrl(Uri.parse(url))
      ? await launchUrl(Uri.parse(url))
      : throw 'Could not launch $url';
}

class _CancelCard extends StatelessWidget {
  const _CancelCard({
    Key? key,
    required this.context,
    required this.locale,
  }) : super(key: key);

  final BuildContext context;
  final AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.all(StyleConsts.margin),
      width: double.infinity,
      height: StyleConsts.buttonHeight,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          SizedBox(
            height: StyleConsts.buttonHeight,
            width: double.maxFinite,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      locale!.cancel,
                      style: TextStyles.textMedium.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _ActionsCard extends StatelessWidget {
  const _ActionsCard({
    Key? key,
    required this.user,
    required this.showSwapInfo,
    required this.swapRequest,
    required this.showViewProfile,
    required this.viewProfileTap,
    required this.onCallTap,
    required this.onSmsTap,
    required this.onChatTap,
  }) : super(key: key);

  final User? user;
  final bool? showSwapInfo;
  final SwapRequest? swapRequest;
  final bool? showViewProfile;
  final Function(BuildContext context) viewProfileTap;
  final Function(BuildContext context) onCallTap;
  final Function(BuildContext context) onSmsTap;
  final Function(BuildContext context) onChatTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsetsDirectional.only(
        top: StyleConsts.margin,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      child: Column(
        children: <Widget>[
          if (showSwapInfo != null)
            SizedBox(
              width: double.maxFinite,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(StyleConsts.borderRadius),
                    topRight: Radius.circular(StyleConsts.borderRadius),
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    if (swapRequest != null) {
                      Navigator.of(context).pushNamed(
                        SwapDetailPage.routeName,
                        arguments: [
                          false,
                          swapRequest,
                        ],
                      );
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      top: StyleConsts.mediumMargin,
                      bottom: StyleConsts.padding,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          locale.viewSwapDetail,
                          style: TextStyles.textMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          if (showSwapInfo != null) const CustomDivider(),
          if (showViewProfile == null)
            SizedBox(
              width: double.maxFinite,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: showSwapInfo != null
                      ? null
                      : const BorderRadius.only(
                          topLeft: Radius.circular(StyleConsts.borderRadius),
                          topRight: Radius.circular(StyleConsts.borderRadius),
                        ),
                  onTap: () => viewProfileTap(context),
                  child: Padding(
                    padding: showSwapInfo != null
                        ? const EdgeInsetsDirectional.only(
                            top: StyleConsts.padding,
                            bottom: StyleConsts.padding,
                          )
                        : const EdgeInsetsDirectional.only(
                            top: StyleConsts.mediumMargin,
                            bottom: StyleConsts.padding,
                          ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          locale.viewProfile,
                          style: TextStyles.textMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          const CustomDivider(),
          if (user!.callAllowed != null && user!.callAllowed!)
            SizedBox(
              width: double.maxFinite,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.zero,
                  onTap: () => onCallTap(context),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      top: StyleConsts.padding,
                      bottom: StyleConsts.padding,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          locale.phoneCall,
                          style: TextStyles.textMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          if (user!.callAllowed != null && user!.callAllowed!)
            const CustomDivider(),
          if (showSwapInfo == null &&
              (user!.callAllowed != null && user!.callAllowed!))
            SizedBox(
              width: double.maxFinite,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.zero,
                  onTap: () => onSmsTap(context),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      top: StyleConsts.padding,
                      bottom: StyleConsts.padding,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          locale.sendSms,
                          style: TextStyles.textMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          if (user!.callAllowed != null && user!.callAllowed!)
            const CustomDivider(),
          if (user!.id != controller.getUserId)
            SizedBox(
              width: double.maxFinite,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(StyleConsts.borderRadius),
                    bottomRight: Radius.circular(StyleConsts.borderRadius),
                  ),
                  onTap: () => onChatTap(context),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      top: StyleConsts.padding,
                      bottom: StyleConsts.mediumMargin,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          locale.chat,
                          style: TextStyles.textMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
        ],
      ),
    );
  }
}

class _UserInfoCard extends StatelessWidget {
  const _UserInfoCard({
    Key? key,
    required this.user,
    required this.context,
  }) : super(key: key);

  final User? user;
  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      padding: const EdgeInsetsDirectional.only(
        top: StyleConsts.padding,
        bottom: StyleConsts.padding,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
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
                    child: Center(
                      child: CustomImage(
                        imageUrl: AppUtil.resizeProfileImage(
                          48,
                          user!.profileImageAddress ?? "",
                        ),
                        width: 48,
                        height: 48,
                        placeHolder: Image.asset(
                          AppImages.placeHolder,
                          fit: BoxFit.cover,
                          width: 48,
                          height: 48,
                        ),
                      ),
                    ),
                  ),
                ),
                Verified(verified: AppUtil.isUserVerified(user)),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  user!.fullName!,
                  style: TextStyles.textTitleMediumBold,
                ),
                const SizedBox(height: StyleConsts.textMargin),
                if (user!.score != null && user!.score != 0)
                  CustomRatingBar(
                    rating: user!.score?.toInt() ?? 0,
                    size: 12,
                    hollowColor: AppColors.starDeactiveColor,
                    filledColor: AppColors.starColor,
                  )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
