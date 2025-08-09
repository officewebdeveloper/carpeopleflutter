import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:universal_platform/universal_platform.dart';
// ignore: depend_on_referenced_packages
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/custom_rating_bar.dart';
import '../../../../core/widgets/verified.dart';
import '../../../chat/data/models/chat_data_model.dart';
import '../../../chat/presentation/pages/chat_page.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../new_car/presentation/widgets/user_info_bottom_sheet.dart';
import '../../../profile/presentation/pages/view_profile_page.dart';

class ContactDetailCard extends StatelessWidget {
  const ContactDetailCard({
    Key? key,
    required this.controller,
    required this.carAd,
  }) : super(key: key);

  final GetStorageController? controller;
  final CarAd? carAd;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    if (carAd!.user!.id != controller!.getUserId) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          Navigator.of(context).pushNamed(
            ViewProfilePage.routeName,
            arguments: carAd!.user,
          );
        },
        child: Container(
          margin: const EdgeInsets.symmetric(
            horizontal: StyleConsts.margin,
          ),
          child: CustomCard(
            decoration: StyleConsts.universalDecoration,
            topMargin: 0,
            bottomMargin: StyleConsts.margin,
            bottomPadding: StyleConsts.mediumMargin,
            width: double.infinity,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Row(
                    children: [
                      const SizedBox(
                        width: StyleConsts.mediumMargin,
                      ),
                      SizedBox(
                        width: 48,
                        child: Stack(
                          children: [
                            SizedBox(
                              width: 48,
                              height: 48,
                              child: ClipOval(
                                child: CustomImage(
                                  imageUrl: AppUtil.resizeProfileImage(
                                    48,
                                    carAd!.user!.profileImageAddress ?? "",
                                  ),
                                  placeHolder: Image.asset(
                                    AppImages.placeHolder,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            Verified(
                              verified: AppUtil.isUserVerified(carAd!.user),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: StyleConsts.padding,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              carAd!.user!.fullName!,
                              style: TextStyles.textMediumBold,
                            ),
                            const SizedBox(height: StyleConsts.textMargin),
                            if (carAd!.user!.score != null &&
                                carAd!.user!.score != 0)
                              CustomRatingBar(
                                rating: carAd!.user!.score?.toInt() ?? 0,
                                hollowColor: AppColors.starDeactiveColor,
                                filledColor: AppColors.starColor,
                                size: 12,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsetsDirectional.only(
                      end: StyleConsts.margin,
                    ),
                    child: IconButton(
                      onPressed: () {
                        // ! SHOW MODALBOTTOMSHEET
                        showMaterialModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return UserInfoBottomSheet(
                              carAd!.user,
                              carAd: carAd,
                            );
                          },
                          backgroundColor: Colors.transparent,
                        );
                      },
                      icon: const CustomIcon(
                        icon: AppIcons.menuDot,
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                margin: const EdgeInsetsDirectional.only(
                  top: StyleConsts.padding,
                  start: StyleConsts.mediumMargin,
                  end: StyleConsts.mediumMargin,
                ),
                child: Row(
                  children: <Widget>[
                    if (carAd!.user!.callAllowed!)
                      Expanded(
                        child: CustomButton(
                          onTap: () {
                            try {
                              if (UniversalPlatform.isIOS) {
                                _launchURL(
                                    'tel:${AppUtil.iosFormattedNumber(carAd!.user!.phoneNumber!)}');
                              } else if (UniversalPlatform.isAndroid) {
                                _launchURL('tel:${carAd!.user!.phoneNumber}');
                              } else {
                                FlutterClipboard.copy(
                                        '${carAd!.user!.phoneNumber}')
                                    .then(
                                  (value) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          '${carAd!.user!.phoneNumber} ${locale!.copiedToClipBoard}',
                                          style: TextStyles.textSmall
                                              .copyWith(color: Colors.white),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              }
                            } catch (e, s) {
                              AppUtil.captureException(e, stackTrace: s);
                            }
                          },
                          height: 42,
                          title: locale!.call,
                          margin: const EdgeInsetsDirectional.only(
                            end: StyleConsts.margin,
                          ),
                          width: double.infinity,
                          color: AppColors.greenColor,
                        ),
                      ),
                    if (carAd!.user!.id != controller!.getUserId)
                      Expanded(
                        child: CustomButton(
                          onTap: () {
                            Navigator.of(context).pushNamed(
                              ChatPage.routeName,
                              arguments: ChatDataModel(
                                username: carAd!.user!.fullName!,
                                userImage: carAd!.user!.profileImageAddress!,
                                chatId: FirebaseUtil.getChatId(
                                  FirebaseUtil.auth.currentUser!.uid,
                                  carAd!.user!.firebaseUID ?? '',
                                ),
                                userId: carAd!.user!.firebaseUID ?? '',
                                myId: FirebaseUtil.auth.currentUser!.uid,
                                userUUID: carAd!.user!.id!,
                                myUUID: controller!.getUserId,
                              ),
                            );
                          },
                          title: locale!.chat,
                          height: 42,
                          width: double.infinity,
                          margin: EdgeInsetsDirectional.only(
                            start: carAd!.user!.callAllowed!
                                ? StyleConsts.margin
                                : 0,
                          ),
                          color: AppColors.accentColor,
                        ),
                      ),
                  ],
                ),
              )
            ],
          ),
        ),
      );
    } else {
      return const Offstage();
    }
  }

  void _launchURL(String url) async => await canLaunchUrl(Uri.parse(url))
      ? await launchUrl(Uri.parse(url))
      : throw 'Could not launch $url';
}
