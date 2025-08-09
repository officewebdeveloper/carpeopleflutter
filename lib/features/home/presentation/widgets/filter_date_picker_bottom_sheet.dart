import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_bottom_sheet.dart';
import '../../../../core/widgets/custom_button.dart';
import '../cubit/filter_cubits/filter_from_date_cubit.dart';
import '../cubit/filter_cubits/filter_to_date_cubit.dart';

class FilterDatePickerBottomSheet extends StatefulWidget {
  final String title;
  final int dateType;
  final DateTime? time;
  final DateTime? lastSelectedDate;

  const FilterDatePickerBottomSheet({
    Key? key,
    required this.title,
    required this.dateType,
    required this.time,
    this.lastSelectedDate,
  }) : super(key: key);
  @override
  State<FilterDatePickerBottomSheet> createState() =>
      _FilterDatePickerBottomSheetState();
}

class _FilterDatePickerBottomSheetState
    extends State<FilterDatePickerBottomSheet> {
  DateRangePickerController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = DateRangePickerController();
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return CustomBottomSheet(
      children: [
        Row(
          children: <Widget>[
            const SizedBox(
              width: StyleConsts.mediumMargin,
            ),
            Text(
              widget.title,
              style: TextStyles.textTitleMediumBold,
            ),
          ],
        ),
        const SizedBox(height: StyleConsts.mediumMargin),
        SfDateRangePicker(
          navigationDirection: DateRangePickerNavigationDirection.vertical,
          navigationMode: DateRangePickerNavigationMode.snap,
          selectionMode: DateRangePickerSelectionMode.single,
          monthViewSettings: const DateRangePickerMonthViewSettings(
            firstDayOfWeek: 1,
          ),
          showNavigationArrow: true,
          // minDate: DateTime.now(),
          headerStyle: DateRangePickerHeaderStyle(
            textAlign: TextAlign.center,
            textStyle: TextStyles.textMediumBold.copyWith(fontSize: 15),
          ),
          initialSelectedDate: widget.lastSelectedDate,
          enablePastDates: true,
          //showActionButtons: true,
          rangeSelectionColor: Colors.black.withOpacity(0.15),
          controller: _controller,
          endRangeSelectionColor: AppColors.accentColor,
        ),
        Container(
          margin: const EdgeInsetsDirectional.only(
            top: StyleConsts.margin,
            start: StyleConsts.padding,
            end: StyleConsts.padding,
            bottom: StyleConsts.padding,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Expanded(
                child: CustomButton(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  title: locale.cancel,
                  width: double.infinity,
                  margin: const EdgeInsetsDirectional.only(
                    end: StyleConsts.margin,
                  ),
                  color: AppColors.lightButtonBG,
                  textColor: AppColors.textSubtitleColor,
                ),
              ),
              Expanded(
                child: widget.dateType == 0
                    ? BlocListener<FilterFromDateCubit, FilterFromDateState>(
                        listener: (context, state) {
                          if (state is FilterFromDateError) {
                            AppUtil.showToast(
                              _errorMessage(state.pickDateError, locale),
                            );
                          } else if (state is FilterFromDateLoaded) {
                            Navigator.of(context).pop();
                          }
                        },
                        child: CustomButton(
                          onTap: () {
                            if (_controller!.selectedDate != null) {
                              context.read<FilterFromDateCubit>().pickFrom(
                                    context,
                                    _controller!.selectedDate,
                                    widget.time,
                                  );
                            } else {
                              AppUtil.showToast(
                                locale.pleaseSelectADate,
                              );
                            }
                          },
                          title: locale.select,
                          width: double.infinity,
                          margin: const EdgeInsetsDirectional.only(
                            start: StyleConsts.margin,
                          ),
                        ),
                      )
                    : BlocListener<FilterToDateCubit, FilterToDateState>(
                        listener: (context, state) {
                          if (state is FilterToDateError) {
                            AppUtil.showToast(
                              _errorMessage(state.pickDateError, locale),
                            );
                          } else if (state is FilterToDateLoaded) {
                            Navigator.of(context).pop();
                          }
                        },
                        child: CustomButton(
                          onTap: () {
                            if (_controller!.selectedDate != null) {
                              context.read<FilterToDateCubit>().pickTo(
                                    context,
                                    _controller!.selectedDate,
                                    widget.time,
                                  );
                            } else {
                              AppUtil.showToast(
                                locale.pleaseSelectADate,
                              );
                            }
                          },
                          title: locale.select,
                          width: double.infinity,
                          margin: const EdgeInsetsDirectional.only(
                            start: StyleConsts.margin,
                          ),
                        ),
                      ),
              )
            ],
          ),
        ),
      ],
    );
  }

  String _errorMessage(
      FilterPickDateError filterPickDateError, AppLocalizations locale) {
    switch (filterPickDateError) {
      case FilterPickDateError.cannotBeMoreThanTo:
        return locale.fromCannotBeAfterTo;
      case FilterPickDateError.cannotBeLessThanBefore:
        return locale.toCannotBeBeforeFrom;
      default:
        return '';
    }
  }
}
