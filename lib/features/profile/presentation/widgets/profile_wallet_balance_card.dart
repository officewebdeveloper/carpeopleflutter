import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/currency_format.dart';
import '../../../../core/util/get_storage_controller.dart';

class ProfileWalletBalanceCard extends StatelessWidget {
  const ProfileWalletBalanceCard({
    Key? key,
    required this.locale,
    required this.controller,
    required this.goToWithdrawPage,
  }) : super(key: key);

  final AppLocalizations? locale;
  final GetStorageController? controller;
  final VoidCallback goToWithdrawPage;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: goToWithdrawPage,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsetsDirectional.only(
          start: StyleConsts.margin,
          end: StyleConsts.margin,
          top: StyleConsts.margin,
        ),
        decoration: StyleConsts.universalDecoration,
        child: SizedBox(
          height: 54,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      locale!.wallet,
                      style: TextStyles.textMediumBold.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsetsDirectional.only(),
                      child: Text(
                        '${locale!.currency} ${addSpaces(controller!.getAccountBalance)}',
                        style: TextStyles.textSmallBold.copyWith(
                          color: AppColors.accentColor,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(width: StyleConsts.mediumMargin),
            ],
          ),
        ),
      ),
    );
  }
}
