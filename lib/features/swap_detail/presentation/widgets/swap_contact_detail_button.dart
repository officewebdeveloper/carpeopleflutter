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
import '../../../new_car/presentation/widgets/user_info_bottom_sheet.dart';
import '../../../profile/presentation/pages/view_profile_page.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/util/swap_util.dart';

class SwapContactDetailButton extends StatelessWidget {
  const SwapContactDetailButton({
    Key? key,
    required bool isMe,
    required SwapRequest? request,
    required AppLocalizations? locale,
    required GetStorageController? controller,
  })  : _isMe = isMe,
        _request = request,
        _locale = locale,
        _controller = controller,
        super(key: key);

  final bool _isMe;
  final SwapRequest? _request;
  final AppLocalizations? _locale;
  final GetStorageController? _controller;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        Navigator.of(context).pushNamed(
          ViewProfilePage.routeName,
          arguments: _isMe
              ? _request!.receiverSwapAdReq!.user
              : _request!.senderSwapAdReq!.user,
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
        child: CustomCard(
          width: double.infinity,
          decoration: StyleConsts.universalDecoration,
          children: [
            Row(
              children: <Widget>[
                Expanded(
                  child: Row(
                    children: [
                      const SizedBox(width: StyleConsts.mediumMargin),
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
                                    _isMe
                                        ? _request!.receiverSwapAdReq!.user!
                                            .profileImageAddress!
                                        : _request!.senderSwapAdReq!.user!
                                            .profileImageAddress!,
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
                            Verified(
                              verified: _isMe &&
                                  AppUtil.isUserVerified(
                                    _request!.receiverSwapAdReq!.user,
                                  ),
                            ),
                            Verified(
                              verified: !_isMe &&
                                  AppUtil.isUserVerified(
                                    _request!.senderSwapAdReq!.user,
                                  ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(width: StyleConsts.padding),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _isMe
                                ? _request!.receiverSwapAdReq!.user!.fullName!
                                : _request!.senderSwapAdReq!.user!.fullName!,
                            style: TextStyles.textMediumBold,
                          ),
                          const SizedBox(height: StyleConsts.textMargin),
                          if (SwapUtil.canShowScore(_isMe, _request))
                            CustomRatingBar(
                              rating: _isMe
                                  ? _request!.receiverSwapAdReq!.user!.score!
                                      .toInt()
                                  : _request!.senderSwapAdReq!.user!.score!
                                      .toInt(),
                              hollowColor: AppColors.starDeactiveColor,
                              filledColor: AppColors.starColor,
                              size: 12,
                            ),
                        ],
                      )
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    try {
                      showMaterialModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return UserInfoBottomSheet(
                            _isMe
                                ? _request!.receiverSwapAdReq!.user
                                : _request!.senderSwapAdReq!.user,
                          );
                        },
                        backgroundColor: Colors.transparent,
                      );
                    } catch (e, s) {
                      AppUtil.captureException(e, stackTrace: s);
                    }
                  },
                  icon: const CustomIcon(
                    icon: AppIcons.menuDot,
                  ),
                ),
                const SizedBox(width: StyleConsts.mediumMargin),
              ],
            ),
            Container(
              margin: const EdgeInsetsDirectional.only(
                top: StyleConsts.padding,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  const SizedBox(width: StyleConsts.mediumMargin),
                  if (_isMe
                      ? _request!.receiverSwapAdReq!.user!.callAllowed!
                      : _request!.senderSwapAdReq!.user!.callAllowed!)
                    _CallButton(
                      locale: _locale,
                      isMe: _isMe,
                      request: _request,
                    ),
                  _ChatButton(
                    isMe: _isMe,
                    request: _request,
                    controller: _controller,
                    locale: _locale,
                  ),
                  const SizedBox(width: StyleConsts.mediumMargin),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _CallButton extends StatelessWidget {
  const _CallButton({
    Key? key,
    required AppLocalizations? locale,
    required bool isMe,
    required SwapRequest? request,
  })  : _locale = locale,
        _isMe = isMe,
        _request = request,
        super(key: key);

  final AppLocalizations? _locale;
  final bool _isMe;
  final SwapRequest? _request;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: CustomButton(
        onTap: () {
          try {
            if (UniversalPlatform.isIOS) {
              _launchURL(
                  'tel:${AppUtil.iosFormattedNumber(_isMe ? _request!.receiverSwapAdReq!.user!.phoneNumber! : _request!.senderSwapAdReq!.user!.phoneNumber!)}');
            } else if (UniversalPlatform.isAndroid) {
              _launchURL(
                  'tel:${_isMe ? _request!.receiverSwapAdReq!.user!.phoneNumber : _request!.senderSwapAdReq!.user!.phoneNumber}');
            } else {
              FlutterClipboard.copy(_isMe
                      ? _request!.receiverSwapAdReq!.user!.phoneNumber!
                      : _request!.senderSwapAdReq!.user!.phoneNumber!)
                  .then(
                (value) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${_isMe ? _request!.receiverSwapAdReq!.user!.phoneNumber : _request!.senderSwapAdReq!.user!.phoneNumber} ${_locale!.copiedToClipBoard}',
                        style:
                            TextStyles.textSmall.copyWith(color: Colors.white),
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
        title: _locale!.call,
        width: double.infinity,
        height: StyleConsts.buttonHeight,
        margin: const EdgeInsetsDirectional.only(end: StyleConsts.margin),
        color: AppColors.greenColor,
      ),
    );
  }

  void _launchURL(String url) async => await canLaunchUrl(Uri.parse(url))
      ? await launchUrl(Uri.parse(url))
      : throw 'Could not launch $url';
}

class _ChatButton extends StatelessWidget {
  const _ChatButton({
    Key? key,
    required bool isMe,
    required SwapRequest? request,
    required GetStorageController? controller,
    required AppLocalizations? locale,
  })  : _isMe = isMe,
        _request = request,
        _controller = controller,
        _locale = locale,
        super(key: key);

  final bool _isMe;
  final SwapRequest? _request;
  final GetStorageController? _controller;
  final AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: CustomButton(
        onTap: () {
          Navigator.of(context).pushNamed(
            ChatPage.routeName,
            arguments: ChatDataModel(
              username: _isMe
                  ? _request!.receiverSwapAdReq!.user!.fullName!
                  : _request!.senderSwapAdReq!.user!.fullName!,
              userImage: _isMe
                  ? _request!.receiverSwapAdReq!.user!.profileImageAddress!
                  : _request!.senderSwapAdReq!.user!.profileImageAddress!,
              chatId: FirebaseUtil.getChatId(
                FirebaseUtil.auth.currentUser!.uid,
                _isMe
                    ? _request!.receiverSwapAdReq!.user!.firebaseUID ?? ""
                    : _request!.senderSwapAdReq!.user!.firebaseUID ?? "",
              ),
              userId: _isMe
                  ? _request!.receiverSwapAdReq!.user!.firebaseUID ?? ""
                  : _request!.senderSwapAdReq!.user!.firebaseUID ?? "",
              myId: FirebaseUtil.auth.currentUser!.uid,
              userUUID: _isMe
                  ? _request!.receiverSwapAdReq!.user!.id!
                  : _request!.senderSwapAdReq!.user!.id!,
              myUUID: _controller!.getUserId,
            ),
          );
        },
        title: _locale!.chat,
        width: double.infinity,
        height: StyleConsts.buttonHeight,
        margin: EdgeInsetsDirectional.only(
            start: (_isMe
                    ? _request!.receiverSwapAdReq!.user!.callAllowed!
                    : _request!.senderSwapAdReq!.user!.callAllowed!)
                ? StyleConsts.margin
                : 0),
      ),
    );
  }
}
