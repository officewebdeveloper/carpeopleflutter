import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_bottom_sheet.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_row.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/util/swap_util.dart';

class ConfirmSwapRulesBottomSheet extends StatefulWidget {
  const ConfirmSwapRulesBottomSheet({
    Key? key,
    required this.swap,
    required this.onSubmit,
  }) : super(key: key);

  final SwapRequest swap;
  final VoidCallback onSubmit;

  @override
  State<ConfirmSwapRulesBottomSheet> createState() =>
      _ConfirmSwapRulesBottomSheetState();
}

class _ConfirmSwapRulesBottomSheetState
    extends State<ConfirmSwapRulesBottomSheet> {
  AppLocalizations? locale;
  bool noAccidents = false;
  bool noSmoking = false;
  bool noFines = false;
  bool carWashed = false;
  bool tankIsFull = false;

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);
    return CustomBottomSheet(
      children: [
        CustomRow(
          horizontalMargin: const HorizontalMargin.symmetric(
            margin: StyleConsts.mediumMargin,
          ),
          child: Text(
            locale!.confirmSwapRules,
            style: TextStyles.textTitleMediumBold,
          ),
        ),
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(margin: StyleConsts.padding),
        ),
        ConfirmCheckbox(
          title: locale!.iDidNotHaveAnyAccidentsWithTheCar,
          isChecked: noAccidents,
          updateChecked: updateNoAccidents,
        ),
        const SizedBox(height: StyleConsts.padding),
        ConfirmCheckbox(
          title: locale!.iDidNotSmokeInTheCar,
          isChecked: noSmoking,
          updateChecked: updateNoSmoking,
        ),
        const SizedBox(height: StyleConsts.padding),
        ConfirmCheckbox(
          title: locale!.iDidNotHaveAnyFinesWithTheCar,
          isChecked: noFines,
          updateChecked: updateNoFines,
        ),
        if (showCarWashed)
          Column(
            children: [
              const SizedBox(height: StyleConsts.padding),
              ConfirmCheckbox(
                title: locale!.carIsWashed,
                isChecked: carWashed,
                updateChecked: updateCarWashed,
              ),
            ],
          ),
        if (showTankIsFull)
          Column(
            children: [
              const SizedBox(height: StyleConsts.padding),
              ConfirmCheckbox(
                title: locale!.tankIsFull,
                isChecked: tankIsFull,
                updateChecked: updateTankIsFull,
              ),
            ],
          ),
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(
            margin: StyleConsts.padding,
          ),
        ),
        CustomRow(
          horizontalMargin: const HorizontalMargin.symmetric(
            margin: StyleConsts.mediumMargin,
          ),
          child: CustomButton(
            onTap: submitData,
            title: locale!.submit,
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: StyleConsts.padding),
          ),
        ),
      ],
    );
  }

  bool get showCarWashed =>
      (SwapUtil.isMe(widget.swap) &&
          widget.swap.receiverSwapAdReq!.carWashed!) ||
      (!SwapUtil.isMe(widget.swap) && widget.swap.senderSwapAdReq!.carWashed!);

  bool get showTankIsFull =>
      (SwapUtil.isMe(widget.swap) &&
          widget.swap.receiverSwapAdReq!.fillThank!) ||
      (!SwapUtil.isMe(widget.swap) && widget.swap.senderSwapAdReq!.fillThank!);

  void updateNoAccidents() {
    setState(() {
      noAccidents = !noAccidents;
    });
  }

  void updateNoSmoking() {
    setState(() {
      noSmoking = !noSmoking;
    });
  }

  void updateNoFines() {
    setState(() {
      noFines = !noFines;
    });
  }

  void updateCarWashed() {
    setState(() {
      carWashed = !carWashed;
    });
  }

  void updateTankIsFull() {
    setState(() {
      tankIsFull = !tankIsFull;
    });
  }

  void submitData() {
    widget.onSubmit();
  }
}

class ConfirmCheckbox extends StatelessWidget {
  const ConfirmCheckbox({
    Key? key,
    required this.title,
    required this.isChecked,
    required this.updateChecked,
  }) : super(key: key);

  final String title;
  final bool isChecked;
  final VoidCallback updateChecked;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomRow(
          horizontalMargin: const HorizontalMargin.symmetric(
            margin: StyleConsts.mediumMargin,
          ),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: updateChecked,
            child: Row(
              children: [
                CustomCheckBox(
                  squared: true,
                  size: 20,
                  isChecked: isChecked,
                  margin: const EdgeInsetsDirectional.only(
                    end: StyleConsts.padding,
                    start: StyleConsts.textMargin,
                  ),
                  onTap: updateChecked,
                ),
                Text(
                  title,
                  style: TextStyles.textMedium,
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
