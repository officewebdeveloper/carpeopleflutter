import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:swappy/core/app_constants/app_images.dart';
import 'package:swappy/core/colors/app_colors.dart';

import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/styles/text_styles.dart';
import '../../../../../core/widgets/custom_footer.dart';
import '../../../../../core/widgets/widget_view.dart';
import '../step_header_widget.dart';
import 'step_license_plate.dart';

class StepLicensePlateWidgetView
    extends WidgetView<StepLicensePlate, StepLicensePlateController> {
  const StepLicensePlateWidgetView(StepLicensePlateController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: state.onBackPressed,
      child: Column(
        children: [
          StepHeaderWidget(
            step: widget.step,
          ),
          Expanded(
              child: ListView(
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: <Widget>[
                    Container(
                      decoration: StyleConsts.universalDecoration,
                      width: double.infinity,
                      margin: const EdgeInsetsDirectional.only(
                        top: StyleConsts.margin,
                        bottom: StyleConsts.mediumMargin,
                        start: StyleConsts.margin,
                        end: StyleConsts.margin,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            margin: const EdgeInsetsDirectional.only(
                              top: StyleConsts.mediumMargin,
                              end: StyleConsts.mediumMargin,
                              start: StyleConsts.mediumMargin,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  state.locale!.licensePlate,
                                  textAlign: TextAlign.justify,
                                  style: TextStyles.textMediumBold.copyWith(
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  state.locale!.enterYourLicensePlate,
                                  style: TextStyles.textSmall,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: StyleConsts.mediumMargin),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 260,
                                height: 60,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 3,
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 30,
                                      height: 60,
                                      decoration: const BoxDecoration(
                                        color: Color(0xff0339A6),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            AppImages.euStar,
                                            width: 26,
                                            height: 26,
                                            fit: BoxFit.cover,
                                          ),
                                          const SizedBox(height: 0),
                                          Text(
                                            "S",
                                            style: TextStyles.textMediumBold
                                                .copyWith(
                                              color: Colors.white,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      width: 2,
                                      height: 60,
                                      decoration: const BoxDecoration(
                                        color: Colors.black,
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                        ),
                                        padding: const EdgeInsets.only(
                                          top: 7,
                                        ),
                                        child: LayoutBuilder(
                                            builder: (context, contstraints) {
                                          return Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              SizedBox(
                                                width:
                                                    contstraints.maxWidth - 24,
                                                child: TextField(
                                                  autocorrect: false,
                                                  enableSuggestions: false,
                                                  maxLength: 7,
                                                  maxLines: 1,
                                                  inputFormatters: [
                                                    MaskTextInputFormatter(
                                                      mask: '### ###',
                                                      filter: {
                                                        "#": RegExp(
                                                            r'[a-zA-Z0-9]')
                                                      },
                                                      type:
                                                          MaskAutoCompletionType
                                                              .lazy,
                                                    )
                                                  ],
                                                  buildCounter: (
                                                    context, {
                                                    required currentLength,
                                                    required isFocused,
                                                    maxLength,
                                                  }) =>
                                                      const Offstage(),
                                                  keyboardType: TextInputType
                                                      .visiblePassword,
                                                  textCapitalization:
                                                      TextCapitalization
                                                          .characters,
                                                  decoration: InputDecoration(
                                                    border: InputBorder.none,
                                                    enabledBorder:
                                                        InputBorder.none,
                                                    focusColor:
                                                        Colors.transparent,
                                                    focusedBorder:
                                                        InputBorder.none,
                                                    fillColor: Colors.white,
                                                    filled: true,
                                                    contentPadding:
                                                        EdgeInsets.zero,
                                                    hintMaxLines: 1,
                                                    hintText: "AOP 857",
                                                    hintStyle: TextStyles
                                                        .textMediumBold
                                                        .copyWith(
                                                      fontSize: 40,
                                                      color: AppColors
                                                          .hintInputTextColor,
                                                      letterSpacing: 4,
                                                      decoration:
                                                          TextDecoration.none,
                                                    ),
                                                  ),
                                                  style: TextStyles
                                                      .textMediumBold
                                                      .copyWith(
                                                    fontSize: 40,
                                                    color: Colors.black,
                                                    letterSpacing: 4,
                                                    decoration:
                                                        TextDecoration.none,
                                                  ),
                                                  showCursor: false,
                                                ),
                                              ),
                                            ],
                                          );
                                        }),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: StyleConsts.mediumMargin),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
          // ! NEXT BUTTON
          CustomFooter(
            onTap: state.onNextTap,
            title: state.locale!.next,
          ),
        ],
      ),
    );
  }
}
