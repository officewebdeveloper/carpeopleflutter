import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_bottom_sheet.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_row.dart';

class PremiumAccountBottomSheet extends StatelessWidget {
  const PremiumAccountBottomSheet({
    Key? key,
    required this.isMe,
  }) : super(key: key);

  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: CustomBottomSheet(
        children: [
          SvgPicture.asset(
            AppImages.vectorPremiumAccount,
            width: 162,
            height: 162,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: StyleConsts.padding),
          CustomRow(
            horizontalMargin: const HorizontalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
            child: Column(
              children: [
                Text(
                  isMe
                      ? "${locale!.premiumAccountUntil} 2023/07/03" // TODO: Add real date
                      : locale!.premiumAccount,
                  style: TextStyles.textTitleMediumBold,
                ),
                const SizedBox(height: StyleConsts.margin),
                Text(
                  locale.premiumAccountDetail,
                  style: TextStyles.textMedium,
                ),
                const SizedBox(height: 26),
                CustomButton(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  title: locale.gotIt,
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: StyleConsts.padding),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
