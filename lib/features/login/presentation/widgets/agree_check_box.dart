import 'package:flutter/cupertino.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_row.dart';
import '../../../settings/presentation/pages/privacy_policy_page.dart';
import '../../../settings/presentation/pages/terms_and_conditions_page.dart';

class AgreeCheckBox extends StatelessWidget {
  const AgreeCheckBox({
    Key? key,
    required this.isChecked,
    required this.onTap,
  }) : super(key: key);

  final bool isChecked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final mediaQuery = MediaQuery.of(context).size;
    return CustomRow(
      horizontalMargin: const HorizontalMargin.symmetric(margin: 32),
      child: Column(
        children: [
          const SizedBox(height: 16),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: Row(
              children: <Widget>[
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    end: StyleConsts.margin,
                  ),
                  height: 20,
                  width: 20,
                  decoration: BoxDecoration(
                    color: isChecked
                        ? AppColors.accentColor
                        : AppColors.inputBGColor,
                    border: Border.all(
                      color: AppColors.borderColor,
                      width: 0.8,
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(8)),
                  ),
                  child: isChecked
                      ? Icon(
                          CupertinoIcons.check_mark,
                          size: 12,
                          color: isChecked
                              ? CupertinoColors.white
                              : CupertinoColors.systemGrey,
                        )
                      : Container(
                          decoration: const BoxDecoration(
                            color: AppColors.inputBGColor,
                            borderRadius: BorderRadius.all(Radius.circular(13)),
                          ),
                        ),
                ),
                Row(
                  children: <Widget>[
                    Text(
                      '${locale.iAgree} ',
                      style: TextStyles.textSmall.copyWith(
                          fontSize: mediaQuery.width < 360 ? 9 : 10.5),
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed(TermsAndConditionsPage.routeName);
                      },
                      child: Text(
                        locale.termsAndConditions,
                        style: TextStyles.textButtonSmall.copyWith(
                          fontSize: mediaQuery.width < 360 ? 9 : 10.5,
                          color: AppColors.accentColor,
                        ),
                      ),
                    ),
                    Text(
                      ' ${locale.and} ',
                      style: TextStyles.textSmall.copyWith(
                          fontSize: mediaQuery.width < 360 ? 9 : 10.5),
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed(PrivacyPolicyPage.routeName);
                      },
                      child: Text(
                        locale.privacyPolicy,
                        style: TextStyles.textButtonSmall.copyWith(
                          fontSize: mediaQuery.width < 360 ? 9 : 10.5,
                          color: AppColors.accentColor,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
