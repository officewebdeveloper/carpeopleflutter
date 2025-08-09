import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_checkbox.dart';

class EditProfilePhoneNumberCard extends StatelessWidget {
  const EditProfilePhoneNumberCard({
    Key? key,
    required this.allowCalls,
    required this.updateAllowCalls,
  }) : super(key: key);

  final bool allowCalls;
  final VoidCallback updateAllowCalls;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.margin,
        end: StyleConsts.margin,
        top: StyleConsts.margin,
      ),
      decoration: StyleConsts.universalDecoration,
      child: Container(
        padding: const EdgeInsets.all(StyleConsts.mediumMargin),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  locale.myPhone,
                  style: TextStyles.textMediumBold,
                ),
                Text(
                  AppUtil.formatPhoneNumber(controller.getPhoneNumber),
                  style: TextStyles.textSmallBold.copyWith(
                    color: AppColors.textSubtitleColor,
                  ),
                )
              ],
            ),
            const SizedBox(height: StyleConsts.mediumMargin),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: updateAllowCalls,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  CustomCheckBox(
                    isChecked: allowCalls,
                    squared: true,
                    size: 20,
                    margin: const EdgeInsetsDirectional.only(
                      end: StyleConsts.margin,
                    ),
                    onTap: updateAllowCalls,
                  ),
                  Text(
                    locale.allowOthersToSeeMyPhoneNumber,
                    style: TextStyles.textSmall,
                  ),
                  const SizedBox(width: StyleConsts.margin),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
