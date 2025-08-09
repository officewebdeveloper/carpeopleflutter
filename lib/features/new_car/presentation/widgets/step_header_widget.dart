import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_divider.dart';

class StepHeaderWidget extends StatelessWidget {
  final int step;
  final int totalSteps;

  const StepHeaderWidget({
    Key? key,
    required this.step,
    this.totalSteps = 6,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          margin: EdgeInsets.zero,
          elevation: 0,
          shadowColor: AppColors.shadowColor,
          clipBehavior: Clip.hardEdge,
          shape: const RoundedRectangleBorder(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(
                height: StyleConsts.buttonHeight,
                child: Center(
                  child: Text(
                    '${AppLocalizations.of(context)!.newCarStep}${' $step / $totalSteps'}',
                    style: TextStyles.textSmallBold
                        .copyWith(color: AppColors.accentColor),
                  ),
                ),
              )
            ],
          ),
        ),
        Stack(
          children: [
            const CustomDivider(),
            Container(
              width: (MediaQuery.of(context).size.width / totalSteps) * step,
              height: 1,
              color: AppColors.accentColor,
            )
          ],
        )
      ],
    );
  }
}
