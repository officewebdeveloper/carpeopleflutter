import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/widget_view.dart';
import '../bloc/send_swap_request_bloc.dart';
import 'car_condition_checkbox.dart';
import 'swap_request_received_step_two.dart';
import 'swap_request_step_two.dart';

class SwapRequestReceivedStepTwoView extends WidgetView<
    SwapRequestReceivedStepTwo, SwapRequestReceivedStepTwoController> {
  const SwapRequestReceivedStepTwoView(
    SwapRequestReceivedStepTwoController state, {
    Key? key,
  }) : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return KeyboardDismisser(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: <Widget>[
                      Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: StyleConsts.margin,
                        ),
                        child: FormBuilder(
                          key: state.formKey,
                          child: CustomCard(
                            topMargin: StyleConsts.margin,
                            bottomMargin: StyleConsts.mediumMargin,
                            bottomPadding: StyleConsts.mediumMargin,
                            topPadding: StyleConsts.mediumMargin,
                            width: double.infinity,
                            decoration: StyleConsts.universalDecoration,
                            children: [
                              Container(
                                margin: const EdgeInsetsDirectional.only(
                                  start: StyleConsts.mediumMargin,
                                  end: StyleConsts.mediumMargin,
                                ),
                                child: Text(
                                  state.locale!.bodyCondition,
                                  style: TextStyles.textMediumBold,
                                ),
                              ),
                              const SizedBox(height: StyleConsts.mediumMargin),
                              CarConditionCheckbox(
                                isChecked: state.bodyCondition ==
                                    CarConditionType.NO_SCRATCHES,
                                title: state.locale!.noScratchesOrDents,
                                onTap: state.bodyConditionNoScratches,
                              ),
                              const SizedBox(height: StyleConsts.mediumMargin),
                              CarConditionCheckbox(
                                isChecked: state.bodyCondition ==
                                    CarConditionType.SCRATCHES,
                                title: state.locale!.scratches,
                                onTap: state.bodyConditionScratches,
                              ),
                              if (state.bodyCondition ==
                                  CarConditionType.SCRATCHES)
                                Container(
                                  margin: const EdgeInsetsDirectional.only(
                                    top: StyleConsts.padding,
                                    start: StyleConsts.mediumMargin,
                                    end: StyleConsts.mediumMargin,
                                  ),
                                  child: FormBuilderTextField(
                                    initialValue: state.bodyInitialScratch,
                                    name: "bodyConditionScratch",
                                    maxLines: 6,
                                    style: TextStyles.textSmall,
                                    keyboardType: TextInputType.multiline,
                                    validator:
                                        state.bodyConditionScratchesValidator,
                                    decoration:
                                        TextFieldDecoration.inputDecorationEdit(
                                      context,
                                      state.locale!.tellUsMoreAboutIt,
                                      verticalPadding: StyleConsts.mediumMargin,
                                    ),
                                  ),
                                ),
                              const SizedBox(height: StyleConsts.mediumMargin),
                              CarConditionCheckbox(
                                isChecked: state.bodyCondition ==
                                    CarConditionType.DENTS,
                                title: state.locale!.dents,
                                onTap: state.bodyConditionDents,
                              ),
                              if (state.bodyCondition == CarConditionType.DENTS)
                                Container(
                                  margin: const EdgeInsetsDirectional.only(
                                    top: StyleConsts.padding,
                                    start: StyleConsts.mediumMargin,
                                    end: StyleConsts.mediumMargin,
                                  ),
                                  child: FormBuilderTextField(
                                    initialValue: state.bodyInitialDent,
                                    name: "bodyConditionDetailDent",
                                    maxLines: 6,
                                    style: TextStyles.textSmall,
                                    keyboardType: TextInputType.multiline,
                                    validator:
                                        state.bodyConditionDentsValidator,
                                    decoration:
                                        TextFieldDecoration.inputDecorationEdit(
                                      context,
                                      state.locale!.tellUsMoreAboutIt,
                                      verticalPadding: StyleConsts.mediumMargin,
                                    ),
                                  ),
                                ),
                              const CustomDivider(
                                verticalMargin: VerticalMargin(
                                  top: StyleConsts.mediumMargin,
                                  bottom: StyleConsts.padding,
                                ),
                              ),
                              Container(
                                margin: const EdgeInsetsDirectional.only(
                                  start: StyleConsts.mediumMargin,
                                  end: StyleConsts.mediumMargin,
                                ),
                                child: Text(
                                  state.locale!.wheels,
                                  style: TextStyles.textMediumBold,
                                ),
                              ),
                              const SizedBox(height: StyleConsts.mediumMargin),
                              CarConditionCheckbox(
                                isChecked: state.wheelCondition ==
                                    CarConditionType.NO_SCRATCHES,
                                title: state.locale!.noScratchesOrDents,
                                onTap: state.wheelsNoScratches,
                              ),
                              const SizedBox(height: StyleConsts.mediumMargin),
                              CarConditionCheckbox(
                                isChecked: state.wheelCondition ==
                                    CarConditionType.SCRATCHES,
                                title: state.locale!.scratches,
                                onTap: state.wheelsScratches,
                              ),
                              if (state.wheelCondition ==
                                  CarConditionType.SCRATCHES)
                                Container(
                                  margin: const EdgeInsetsDirectional.only(
                                    top: StyleConsts.padding,
                                    start: StyleConsts.mediumMargin,
                                    end: StyleConsts.mediumMargin,
                                  ),
                                  child: FormBuilderTextField(
                                    initialValue: state.wheelInitialScratch,
                                    name: "wheelsDetailScratch",
                                    maxLines: 6,
                                    style: TextStyles.textSmall,
                                    keyboardType: TextInputType.multiline,
                                    validator: state.wheelsScratchesValidator,
                                    decoration:
                                        TextFieldDecoration.inputDecorationEdit(
                                      context,
                                      state.locale!.tellUsMoreAboutIt,
                                      verticalPadding: StyleConsts.mediumMargin,
                                    ),
                                  ),
                                ),
                              const SizedBox(height: StyleConsts.mediumMargin),
                              CarConditionCheckbox(
                                isChecked: state.wheelCondition ==
                                    CarConditionType.DENTS,
                                title: state.locale!.dents,
                                onTap: state.wheelsDents,
                              ),
                              if (state.wheelCondition ==
                                  CarConditionType.DENTS)
                                Container(
                                  margin: const EdgeInsetsDirectional.only(
                                    top: StyleConsts.padding,
                                    start: StyleConsts.mediumMargin,
                                    end: StyleConsts.mediumMargin,
                                  ),
                                  child: FormBuilderTextField(
                                    initialValue: state.wheelInitialDent,
                                    name: "wheelsDetailDent",
                                    maxLines: 6,
                                    keyboardType: TextInputType.multiline,
                                    style: TextStyles.textSmall,
                                    validator: state.wheelsDentsValidator,
                                    decoration:
                                        TextFieldDecoration.inputDecorationEdit(
                                      context,
                                      state.locale!.tellUsMoreAboutIt,
                                      verticalPadding: StyleConsts.mediumMargin,
                                    ),
                                  ),
                                ),
                              const CustomDivider(
                                verticalMargin: VerticalMargin(
                                  top: StyleConsts.mediumMargin,
                                  bottom: StyleConsts.padding,
                                ),
                              ),
                              Container(
                                margin: const EdgeInsetsDirectional.only(
                                  start: StyleConsts.mediumMargin,
                                  end: StyleConsts.mediumMargin,
                                ),
                                child: Text(
                                  state.locale!.interior,
                                  style: TextStyles.textMediumBold,
                                ),
                              ),
                              const SizedBox(height: StyleConsts.mediumMargin),
                              CarConditionCheckbox(
                                isChecked:
                                    !(state.interiorImperfections ?? true),
                                title: state.locale!.noImperfections,
                                onTap: state.noImperfections,
                              ),
                              const SizedBox(height: StyleConsts.mediumMargin),
                              CarConditionCheckbox(
                                isChecked: state.interiorImperfections ?? false,
                                title: state.locale!.imperfections,
                                onTap: state.onInteriorImperfectionsTap,
                              ),
                              if (state.interiorImperfections ?? false)
                                Container(
                                  margin: const EdgeInsetsDirectional.only(
                                    top: StyleConsts.padding,
                                    start: StyleConsts.mediumMargin,
                                    end: StyleConsts.mediumMargin,
                                  ),
                                  child: FormBuilderTextField(
                                    initialValue: state.interiorInitial,
                                    name: "interiorDetail",
                                    maxLines: 6,
                                    keyboardType: TextInputType.multiline,
                                    style: TextStyles.textSmall,
                                    validator:
                                        state.interiorImperfectionsValidator,
                                    decoration:
                                        TextFieldDecoration.inputDecorationEdit(
                                      context,
                                      state.locale!.tellUsMoreAboutIt,
                                      verticalPadding: StyleConsts.mediumMargin,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CustomDivider(),
              Container(
                height: StyleConsts.footerHeight,
                width: double.maxFinite,
                decoration: StyleConsts.footerDecoration,
                child: Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.symmetric(
                      horizontal: StyleConsts.padding),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Expanded(
                        child: CustomButton(
                          onTap: state.onBackTap,
                          title: state.locale!.back,
                          width: double.infinity,
                          height: StyleConsts.buttonHeight,
                          margin: const EdgeInsetsDirectional.only(
                            end: StyleConsts.margin,
                          ),
                          color: AppColors.lightButtonBG,
                          textColor: AppColors.textSubtitleColor,
                        ),
                      ),
                      Expanded(
                        child: BlocListener<SendSwapRequestBloc,
                            SendSwapRequestState>(
                          listenWhen: (previous, current) =>
                              current is UpdateCarConditionLoaded ||
                              current is UpdateCarConditionError,
                          listener: state.sendSwapRequestStateHanlder,
                          child: CustomButton(
                            onTap: state.onConfirmTap,
                            title: state.locale!.confirm,
                            width: double.infinity,
                            height: StyleConsts.buttonHeight,
                            margin: const EdgeInsetsDirectional.only(
                              start: StyleConsts.margin,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
