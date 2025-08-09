import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_divider.dart';

class EditCardBottomSheet extends StatelessWidget {
  final VoidCallback onEditClicked;
  final VoidCallback onDeleteClicked;

  const EditCardBottomSheet({
    Key? key,
    required this.onEditClicked,
    required this.onDeleteClicked,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return WillPopScope(
      onWillPop: AppUtil.onBottomSheetBackPressed,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            Container(
              width: double.infinity,
              margin:
                  const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(StyleConsts.borderRadius)),
              child: Column(
                children: [
                  SizedBox(
                    width: double.maxFinite,
                    height: StyleConsts.buttonHeight,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onEditClicked,
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(StyleConsts.borderRadius),
                            topRight:
                                Radius.circular(StyleConsts.borderRadius)),
                        child: Container(
                          width: double.infinity,
                          alignment: Alignment.center,
                          margin: const EdgeInsetsDirectional.only(
                            top: StyleConsts.padding,
                            bottom: StyleConsts.padding,
                          ),
                          child: Text(
                            locale.edit,
                            style: TextStyles.textMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const CustomDivider(),
                  SizedBox(
                    width: double.maxFinite,
                    height: StyleConsts.buttonHeight,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onDeleteClicked,
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(StyleConsts.borderRadius),
                          bottomRight: Radius.circular(
                            StyleConsts.borderRadius,
                          ),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          margin: const EdgeInsetsDirectional.only(
                            top: StyleConsts.padding,
                            bottom: StyleConsts.padding,
                          ),
                          child: Text(
                            locale.delete,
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
            Container(
              margin: const EdgeInsetsDirectional.all(StyleConsts.margin),
              width: double.maxFinite,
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
                    height: StyleConsts.buttonHeight,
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
