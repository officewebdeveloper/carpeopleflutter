import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../cubit/new_car_step_cubit.dart';

class StepperButton extends StatelessWidget {
  final VoidCallback onTapNext;
  final String title;

  const StepperButton({
    Key? key,
    required this.onTapNext,
    required this.title,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CustomDivider(),
        Container(
          height: StyleConsts.footerHeight,
          width: double.infinity,
          decoration: StyleConsts.footerDecoration,
          child: Padding(
            padding: const EdgeInsets.all(StyleConsts.padding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: CustomButton(
                        onTap: () {
                          context.read<NewCarStepCubit>().stepBackward();
                        },
                        title: AppLocalizations.of(context)!.back,
                        width: double.infinity,
                        margin: const EdgeInsetsDirectional.only(
                            end: StyleConsts.margin),
                        color: AppColors.lightButtonBG,
                        textColor: AppColors.textSubtitleColor,
                      ),
                    ),
                    Expanded(
                      child: CustomButton(
                        onTap: onTapNext,
                        title: title,
                        width: double.infinity,
                        margin: const EdgeInsetsDirectional.only(
                          start: StyleConsts.margin,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
