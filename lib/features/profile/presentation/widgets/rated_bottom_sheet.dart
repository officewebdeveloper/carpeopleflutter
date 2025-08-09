import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/bottom_sheet_handle.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/custom_rating_bar.dart';
import '../../../../core/widgets/custom_row.dart';
import '../../../../core/widgets/verified.dart';
import '../../domain/entities/comment.dart';

class RatedBottomSheet extends StatefulWidget {
  final Comment? comment;
  final int? index;

  const RatedBottomSheet({
    Key? key,
    required this.comment,
    this.index,
  }) : super(key: key);

  @override
  State<RatedBottomSheet> createState() => _RatedBottomSheetState();
}

class _RatedBottomSheetState extends State<RatedBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return AnimatedPadding(
      duration: const Duration(milliseconds: AppConsts.animationDefault),
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        controller: ModalScrollController.of(context),
        child: Material(
          color: Colors.transparent,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const BottomSheetHandle(),
                  const SizedBox(height: StyleConsts.padding),
                  _Header(widget: widget, locale: locale),
                  SizedBox(
                    width: 68,
                    child: Stack(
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
                                widget.comment!.receiverUser!
                                    .profileImageAddress!,
                              ),
                              placeHolder: Image.asset(
                                AppImages.placeHolder,
                                fit: BoxFit.cover,
                                width: 62,
                                height: 62,
                              ),
                            ),
                          ),
                        ),
                        Verified(
                          verified: AppUtil.isUserVerified(
                            widget.comment!.receiverUser,
                          ),
                          end: 0,
                          iconSize: 24,
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: StyleConsts.mediumMargin),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomRatingBar(
                        rating: widget.comment!.score,
                        hollowColor: AppColors.starDeactiveColor,
                        filledColor: AppColors.starColor,
                        size: 24,
                      ),
                    ],
                  ),
                  const SizedBox(height: StyleConsts.mediumMargin),
                  CustomRow(
                    horizontalMargin: const HorizontalMargin.symmetric(
                      margin: StyleConsts.padding,
                    ),
                    child: Text(
                      widget.comment!.comment!,
                      style: TextStyles.textMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const CustomDivider(
                    verticalMargin: VerticalMargin.symmetric(
                      margin: StyleConsts.padding,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Expanded(
                        child: CustomButton(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          title: locale.close,
                          width: double.infinity,
                          margin: const EdgeInsetsDirectional.only(
                            bottom: StyleConsts.padding,
                            start: StyleConsts.padding,
                            end: StyleConsts.padding,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    Key? key,
    required this.widget,
    required this.locale,
  }) : super(key: key);

  final RatedBottomSheet widget;
  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.padding),
            Expanded(
              child: Text(
                "${locale.yourExperienceWith} ${widget.comment!.receiverUser!.fullName}",
                style: TextStyles.textTitleMediumBold,
              ),
            ),
            const SizedBox(width: StyleConsts.padding),
          ],
        ),
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(
            margin: StyleConsts.padding,
          ),
        ),
      ],
    );
  }
}
