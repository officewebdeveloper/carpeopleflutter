import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/styles/text_styles.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_bottom_sheet.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';

class CancellationPolicyBottomSheet extends StatelessWidget {
  const CancellationPolicyBottomSheet({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return CustomBottomSheet(
      children: [
        _Title(locale: locale),
        const CustomDivider(
          verticalMargin: VerticalMargin(top: StyleConsts.padding),
        ),
        _PolicyItem(
          title: locale.moreThan48HoursBeforeSwapBegins,
          detail: locale.noFee,
        ),
        _PolicyItem(
          title: locale.before4To48Hours,
          detail: locale.twentyFivePercent,
        ),
        _PolicyItem(
          title: locale.lessThan4Hours,
          detail: locale.fullPrice,
          isLast: true,
        ),
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(
            margin: StyleConsts.padding,
          ),
        ),
        Row(
          children: [
            const SizedBox(width: StyleConsts.padding),
            Expanded(
              child: CustomButton(
                onTap: () {
                  Navigator.of(context).pop();
                },
                title: locale.close,
                width: double.infinity,
                margin: EdgeInsets.zero,
                color: AppColors.lightButtonBG,
                textColor: AppColors.textSubtitleColor,
              ),
            ),
            const SizedBox(width: StyleConsts.padding),
          ],
        ),
        const SizedBox(height: StyleConsts.padding),
      ],
    );
  }
}

class _PolicyItem extends StatelessWidget {
  const _PolicyItem({
    Key? key,
    required this.title,
    required this.detail,
    this.isLast = false,
  }) : super(key: key);

  final String title;
  final String detail;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: StyleConsts.padding),
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Expanded(
              child: Row(
                children: <Widget>[
                  Expanded(
                      child: Text(
                    title,
                    style: TextStyles.textSmall,
                  )),
                  const SizedBox(width: StyleConsts.margin),
                  Text(
                    detail,
                    style: TextStyles.textSmall
                        .copyWith(color: AppColors.textSubtitleColor),
                  )
                ],
              ),
            ),
            const SizedBox(width: StyleConsts.padding)
          ],
        ),
        if (!isLast) const SizedBox(height: StyleConsts.padding),
        if (!isLast) const CustomDivider()
      ],
    );
  }
}

class _Title extends StatelessWidget {
  const _Title({
    Key? key,
    required this.locale,
  }) : super(key: key);

  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Text(
              locale.cancellationPolicy,
              style: TextStyles.textTitleMediumBold,
            ),
          ],
        ),
        const SizedBox(height: StyleConsts.textMargin),
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Expanded(
              child: Text(
                locale.cancellationPolicyDetail,
                style: TextStyles.textMedium.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ),
            const SizedBox(width: StyleConsts.mediumMargin),
          ],
        ),
      ],
    );
  }
}
