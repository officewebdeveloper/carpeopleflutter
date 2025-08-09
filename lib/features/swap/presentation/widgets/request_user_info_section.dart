import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/swap_origin.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/verified.dart';
import '../../../new_car/presentation/widgets/user_info_bottom_sheet.dart';
import '../../../profile/presentation/pages/view_profile_page.dart';
import '../../../swap_detail/domain/util/swap_util.dart';
import '../../domain/entities/swap_request.dart';

class RequestUserInfoSection extends StatelessWidget {
  const RequestUserInfoSection({
    Key? key,
    required this.request,
    required this.isMe,
    required this.swapOrigin,
  }) : super(key: key);

  final SwapRequest? request;
  final bool isMe;
  final SwapOrigin swapOrigin;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return GestureDetector(
      onTap: () {
        try {
          Navigator.of(context).pushNamed(
            ViewProfilePage.routeName,
            arguments: isMe
                ? request!.receiverSwapAdReq!.user
                : request!.senderSwapAdReq!.user,
          );
        } on Exception catch (e, s) {
          AppUtil.captureException(e, stackTrace: s);
        }
      },
      child: Container(
        margin: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.padding,
          end: StyleConsts.mediumMargin,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              children: [
                Container(
                  width: 42,
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.mediumMargin,
                  ),
                  child: Stack(
                    children: [
                      SizedBox(
                        width: 42,
                        height: 42,
                        child: ClipOval(
                          child: CustomImage(
                            imageUrl: AppUtil.resizeProfileImage(
                              42,
                              isMe
                                  ? request!.receiverSwapAdReq!.user!
                                          .profileImageAddress ??
                                      ""
                                  : request!.senderSwapAdReq!.user!
                                          .profileImageAddress ??
                                      "",
                            ),
                            width: 42,
                            height: 42,
                            placeHolder: Image.asset(
                              AppImages.placeHolder,
                              width: 42,
                              height: 42,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Verified(
                        verified: isMe &&
                            AppUtil.isUserVerified(
                              request!.receiverSwapAdReq!.user,
                            ),
                        end: -2,
                      ),
                      Verified(
                        verified: !isMe &&
                            AppUtil.isUserVerified(
                              request!.senderSwapAdReq!.user,
                            ),
                        end: -2,
                      )
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.padding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isMe
                            ? request!.receiverSwapAdReq!.user!.fullName!
                            : request!.senderSwapAdReq!.user!.fullName!,
                        style: TextStyles.textMediumBold,
                      ),
                      Text(
                        SwapUtil.handleRequestTitle(
                          swapOrigin,
                          isMe,
                          request,
                          locale!,
                        ),
                        style: TextStyles.textSmall.copyWith(
                            color: AppColors.textSubtitleColor,
                            fontSize: MediaQuery.of(context).size.width < 330
                                ? 11
                                : 12),
                      )
                    ],
                  ),
                )
              ],
            ),
            Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(50),
                onTap: () => showProfileBottomSheet(context),
                child: const CustomIcon(icon: AppIcons.menuDot),
              ),
            )
          ],
        ),
      ),
    );
  }

  void showProfileBottomSheet(BuildContext context) {
    try {
      // ! SHOW INFO BOTTOMSHEET
      showMaterialModalBottomSheet(
        context: context,
        builder: (context) {
          return UserInfoBottomSheet(
            isMe
                ? request!.receiverSwapAdReq!.user
                : request!.senderSwapAdReq!.user,
            showSwapInfo: true,
            swapRequest: request,
          );
        },
        backgroundColor: Colors.transparent,
      );
    } on Exception catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
