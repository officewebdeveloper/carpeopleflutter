import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/custom_rating_bar.dart';
import '../../../../core/widgets/custom_row.dart';
import '../../../../core/widgets/verified.dart';
import '../../../new_car/presentation/widgets/user_info_bottom_sheet.dart';
import '../../../profile/domain/entities/comment.dart';

class CommentItemWidget extends StatelessWidget {
  final Comment comment;
  const CommentItemWidget({
    Key? key,
    required this.comment,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SizedBox(width: StyleConsts.mediumMargin),
        SizedBox(
          width: 56,
          child: Stack(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.black.withOpacity(0.1),
                  ),
                ),
                child: ClipOval(
                  child: CustomImage(
                    imageUrl: AppUtil.resizeProfileImage(
                      56,
                      comment.senderUser!.profileImageAddress!,
                    ),
                    width: 56,
                    height: 56,
                    placeHolder: Image.asset(
                      AppImages.placeHolder,
                      fit: BoxFit.cover,
                      width: 56,
                      height: 56,
                    ),
                  ),
                ),
              ),
              Verified(
                verified: AppUtil.isUserVerified(comment.senderUser),
                iconSize: 18,
                end: 0,
              ),
            ],
          ),
        ),
        const SizedBox(width: StyleConsts.padding),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${_getCommentDate(locale, comment.created!)} ${locale.byLowercase} ${comment.senderUser!.fullName}',
                          style: TextStyles.textSmall.copyWith(
                            color: AppColors.textSubtitleColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 1),
                        CustomRatingBar(
                          rating: comment.score,
                          hollowColor: AppColors.starDeactiveColor,
                          filledColor: AppColors.starColor,
                          size: 12,
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      showMaterialModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent,
                        builder: (_) => UserInfoBottomSheet(comment.senderUser),
                      );
                    },
                    child: const Padding(
                      padding: EdgeInsetsDirectional.only(
                        start: StyleConsts.margin,
                        top: 2,
                        end: StyleConsts.mediumMargin,
                      ),
                      child: CustomIcon(
                        icon: AppIcons.menuDot,
                        size: 20,
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 1),
              CustomRow(
                horizontalMargin:
                    const HorizontalMargin(end: StyleConsts.mediumMargin),
                child: Text(
                  comment.comment ?? "",
                  style: TextStyles.textSmall,
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  String _getCommentDate(AppLocalizations locale, DateTime date) {
    return "${date.day} ${TimeUtil.getMonthName(locale, date.month)} ${date.year}";
  }
}
