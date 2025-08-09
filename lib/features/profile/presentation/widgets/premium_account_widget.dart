import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import 'premium_account_bottom_sheet.dart';

class PreimiumAccountWidget extends StatelessWidget {
  const PreimiumAccountWidget({
    Key? key,
    required this.isFromMyProfile,
  }) : super(key: key);

  final bool isFromMyProfile;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        showMaterialModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          builder: (_) => PremiumAccountBottomSheet(isMe: isFromMyProfile),
        );
      },
      child: Container(
        height: 14,
        margin: const EdgeInsetsDirectional.only(
          start: StyleConsts.textMargin,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 6,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: AppColors.accentColor,
        ),
        child: Center(
          child: Text(
            AppLocalizations.of(context)!.premium,
            style: TextStyles.textSmallBold.copyWith(
              color: Colors.white,
              fontSize: 8,
              height: 1.252,
            ),
          ),
        ),
      ),
    );
  }
}
