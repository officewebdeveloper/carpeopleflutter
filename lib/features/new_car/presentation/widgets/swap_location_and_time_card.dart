import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/car_detail_util.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_drop_down.dart';
import '../../domain/entities/area.dart';
import '../cubit/area_cubit.dart';
import '../cubit/pickup_location_cubit.dart';
import '../cubit/time_picker_cubit.dart';
import 'area_widget.dart';
import 'input_error_widget.dart';

class SwapLocationAndTimeCard extends StatelessWidget {
  const SwapLocationAndTimeCard({
    Key? key,
    required this.onAreaSelected,
    required this.setArea,
    required this.onSelectLocationEmptyTap,
    required this.onSelectLocationTap,
    required this.setAddress,
    required this.changeSwapTime,
    required this.handleAreaState,
    required this.areaError,
    required this.handleLocationState,
    required this.addressError,
  }) : super(key: key);

  final Function(Area? area) onAreaSelected;
  final Function(Area? area) setArea;
  final VoidCallback onSelectLocationEmptyTap;
  final VoidCallback onSelectLocationTap;
  final Function(dynamic address, dynamic lat, dynamic lng) setAddress;
  final Function(int swapTime, int currentSwapTime) changeSwapTime;
  final Function(BuildContext context, Area? state) handleAreaState;
  final bool areaError;
  final Function(BuildContext context, List<dynamic> state) handleLocationState;
  final bool addressError;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.mediumMargin,
      ),
      margin: const EdgeInsets.all(StyleConsts.margin),
      decoration: StyleConsts.universalDecoration,
      child: Column(
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.mediumMargin,
            ),
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const SizedBox(width: StyleConsts.mediumMargin),
                    Text(
                      locale.swapDetail,
                      style: TextStyles.textTitleMediumBold,
                    ),
                  ],
                ),
                const CustomDivider(
                  verticalMargin: VerticalMargin.symmetric(
                    margin: StyleConsts.padding,
                  ),
                ),
                BlocConsumer<AreaCubit, Area?>(
                  listener: handleAreaState,
                  builder: (context, state) {
                    setArea(state);
                    return Container(
                      margin: const EdgeInsetsDirectional.only(
                        start: StyleConsts.mediumMargin,
                        end: StyleConsts.mediumMargin,
                      ),
                      child: AreaWidget(
                        initialValue: state,
                        areaCallback: onAreaSelected,
                        setError: areaError,
                      ),
                    );
                  },
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.mediumMargin,
                    end: StyleConsts.mediumMargin,
                  ),
                  child: InputErrorWidget(
                    showError: areaError,
                    error: locale.pleaseSelectYourAreaOfResidence,
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.mediumMargin,
                    end: StyleConsts.mediumMargin,
                  ),
                  child: BlocConsumer<PickupLocationCubit, List<dynamic>>(
                    listener: handleLocationState,
                    builder: (context, state) {
                      setAddress(state[0], state[1], state[2]);
                      if (state[0] != '') {
                        return CustomDropDown(
                          title: locale.myLocation,
                          hintColor: AppColors.textSubtitleColor,
                          hint: state[0],
                          onTap: onSelectLocationEmptyTap,
                          setError: addressError,
                        );
                      } else {
                        return CustomDropDown(
                          title: locale.myLocation,
                          hint: locale.swapLocationDetail,
                          onTap: onSelectLocationTap,
                          hintColor: AppColors.hintInputTextColor,
                          setError: addressError,
                        );
                      }
                    },
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.mediumMargin,
                    end: StyleConsts.mediumMargin,
                  ),
                  child: InputErrorWidget(
                    showError: addressError,
                    error: locale.pleaseAddYourAddress,
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.mediumMargin,
                    end: StyleConsts.mediumMargin,
                  ),
                  child: BlocBuilder<TimePickerCubit, int>(
                    builder: (context, swapTime) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            margin: const EdgeInsetsDirectional.only(
                              top: StyleConsts.mediumMargin,
                            ),
                            child: Text(
                              locale.swapTime,
                              style: TextStyles.textMediumBold,
                            ),
                          ),
                          const SizedBox(height: StyleConsts.textMargin),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => changeSwapTime(0, swapTime),
                              borderRadius: BorderRadius.circular(
                                  StyleConsts.borderRadius),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: StyleConsts.margin,
                                ),
                                child: Row(
                                  children: <Widget>[
                                    CustomCheckBox(
                                      size: 18,
                                      isChecked: swapTime == 0,
                                      margin: const EdgeInsetsDirectional.only(
                                        end: StyleConsts.padding,
                                        start: StyleConsts.textMargin,
                                      ),
                                      onTap: () => changeSwapTime(0, swapTime),
                                    ),
                                    Text(
                                      CarDetailUtil.swapTimeString(locale, 0),
                                      style: TextStyles.textSmall,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => changeSwapTime(1, swapTime),
                              borderRadius: BorderRadius.circular(
                                  StyleConsts.borderRadius),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: StyleConsts.margin,
                                ),
                                child: Row(
                                  children: <Widget>[
                                    CustomCheckBox(
                                      size: 18,
                                      isChecked: swapTime == 1,
                                      margin: const EdgeInsetsDirectional.only(
                                        end: StyleConsts.padding,
                                        start: StyleConsts.textMargin,
                                      ),
                                      onTap: () => changeSwapTime(1, swapTime),
                                    ),
                                    Text(
                                      CarDetailUtil.swapTimeString(locale, 1),
                                      style: TextStyles.textSmall,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => changeSwapTime(2, swapTime),
                              borderRadius: BorderRadius.circular(
                                  StyleConsts.borderRadius),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: StyleConsts.margin,
                                ),
                                child: Row(
                                  children: <Widget>[
                                    CustomCheckBox(
                                      size: 18,
                                      isChecked: swapTime == 2,
                                      margin: const EdgeInsetsDirectional.only(
                                        end: StyleConsts.padding,
                                        start: StyleConsts.textMargin,
                                      ),
                                      onTap: () => changeSwapTime(2, swapTime),
                                    ),
                                    Text(
                                      CarDetailUtil.swapTimeString(locale, 2),
                                      style: TextStyles.textSmall,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
