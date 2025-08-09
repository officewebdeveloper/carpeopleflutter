import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';

class MyAdBottomSheet extends StatelessWidget {
  final int index;
  final bool? isHibernate;
  final VoidCallback onTapOne;
  final VoidCallback onTapTwo;
  final VoidCallback onTapThree;
  final VoidCallback onTapHibernate;

  const MyAdBottomSheet({
    Key? key,
    required this.index,
    required this.isHibernate,
    required this.onTapOne,
    required this.onTapTwo,
    required this.onTapThree,
    required this.onTapHibernate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return WillPopScope(
      onWillPop: AppUtil.onBottomSheetBackPressed,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
              child: CustomCard(
                width: double.infinity,
                bottomPadding: 0,
                topPadding: 0,
                bottomMargin: 0,
                topMargin: 0,
                children: [
                  // ! PREVIEW BUTTON
                  // SizedBox(
                  //   width: double.infinity,
                  //   child: Material(
                  //     color: Colors.transparent,
                  //     child: InkWell(
                  //       onTap: onTapOne,
                  //       borderRadius: const BorderRadius.only(
                  //         topLeft: Radius.circular(StyleConsts.borderRadius),
                  //         topRight: Radius.circular(StyleConsts.borderRadius),
                  //       ),
                  //       child: Container(
                  //         width: double.infinity,
                  //         alignment: Alignment.center,
                  //         margin: const EdgeInsetsDirectional.only(
                  //           top: StyleConsts.padding,
                  //           bottom: StyleConsts.padding,
                  //         ),
                  //         child: Text(
                  //           locale.previewAd,
                  //           style: TextStyles.textMedium,
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  // const CustomDivider(),
                  // ! EDIT BUTTON
                  SizedBox(
                    width: double.maxFinite,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onTapTwo,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(StyleConsts.borderRadius),
                          topRight: Radius.circular(StyleConsts.borderRadius),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          margin: const EdgeInsetsDirectional.only(
                            top: StyleConsts.padding,
                            bottom: StyleConsts.padding,
                          ),
                          child: Text(
                            locale.editDetail,
                            style: TextStyles.textMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const CustomDivider(),
                  // ! Deactivate BUTTON
                  SizedBox(
                    width: double.maxFinite,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onTapHibernate,
                        child: Container(
                          alignment: Alignment.center,
                          margin: const EdgeInsetsDirectional.only(
                            top: StyleConsts.padding,
                            bottom: StyleConsts.padding,
                          ),
                          child: Text(
                            isHibernate != null
                                ? isHibernate!
                                    ? locale.activate
                                    : locale.deactivate
                                : locale.deactivate,
                            style: TextStyles.textMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const CustomDivider(),
                  // ! DELETE BUTTON
                  SizedBox(
                    width: double.maxFinite,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onTapThree,
                        borderRadius: const BorderRadius.only(
                            bottomLeft:
                                Radius.circular(StyleConsts.borderRadius),
                            bottomRight:
                                Radius.circular(StyleConsts.borderRadius)),
                        child: Container(
                          alignment: Alignment.center,
                          margin: const EdgeInsetsDirectional.only(
                            top: StyleConsts.padding,
                            bottom: StyleConsts.padding,
                          ),
                          child: Text(
                            locale.deleteAd,
                            style: TextStyles.textMedium.copyWith(
                              color: AppColors.colorRed,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // ! CANCEL BUTTON
            Container(
              margin: const EdgeInsetsDirectional.all(StyleConsts.margin),
              height: StyleConsts.buttonHeight,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    width: double.infinity,
                    alignment: Alignment.center,
                    child: Text(
                      locale.cancel,
                      style: TextStyles.textMedium.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
