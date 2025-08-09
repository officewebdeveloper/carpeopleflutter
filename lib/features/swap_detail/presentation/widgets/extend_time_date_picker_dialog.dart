import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_bottom_sheet.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_row.dart';
import '../bloc/time_operation_bloc.dart';

class ExtendTimeDatePickerBottomSheet extends StatefulWidget {
  final DateTime? endDate;
  final String? userId;
  final String? receiverUserId;
  final String? swapId;
  const ExtendTimeDatePickerBottomSheet({
    Key? key,
    required this.endDate,
    required this.userId,
    required this.swapId,
    required this.receiverUserId,
  }) : super(key: key);
  @override
  State<ExtendTimeDatePickerBottomSheet> createState() =>
      _ExtendTimeDatePickerBottomSheetState();
}

class _ExtendTimeDatePickerBottomSheetState
    extends State<ExtendTimeDatePickerBottomSheet> {
  DateRangePickerController? _controller;

  AppLocalizations? locale;

  @override
  void initState() {
    super.initState();
    _controller = DateRangePickerController();
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context)!;
    return CustomBottomSheet(
      children: [
        Row(
          children: <Widget>[
            const SizedBox(
              width: StyleConsts.mediumMargin,
            ),
            Text(
              locale!.extendTime,
              style: TextStyles.textTitleMediumBold,
            ),
          ],
        ),
        const SizedBox(height: StyleConsts.padding),
        SfDateRangePicker(
          navigationDirection: DateRangePickerNavigationDirection.vertical,
          navigationMode: DateRangePickerNavigationMode.snap,
          selectionMode: DateRangePickerSelectionMode.range,
          monthViewSettings: const DateRangePickerMonthViewSettings(
            firstDayOfWeek: 1,
          ),
          minDate: widget.endDate,
          headerStyle: DateRangePickerHeaderStyle(
            textAlign: TextAlign.center,
            textStyle: TextStyles.textMediumBold.copyWith(fontSize: 15),
          ),
          enablePastDates: false,
          rangeSelectionColor: const Color(0xff0174e2).withOpacity(0.12),
          controller: _controller,
          todayHighlightColor: const Color(0xff0174e2),
          endRangeSelectionColor: const Color(0xff0174e2),
          startRangeSelectionColor: const Color(0xff0174e2),
        ),
        CustomRow(
          horizontalMargin: const HorizontalMargin.symmetric(
            margin: StyleConsts.padding,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Expanded(
                child: CustomButton(
                  onTap: onCancelTap,
                  title: locale!.cancel,
                  width: double.infinity,
                  margin: const EdgeInsetsDirectional.only(
                    end: StyleConsts.margin,
                  ),
                  color: AppColors.lightButtonBG,
                  textColor: AppColors.textSubtitleColor,
                ),
              ),
              Expanded(
                child: CustomButton(
                  onTap: onSelectTap,
                  title: locale!.select,
                  width: double.infinity,
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.margin,
                  ),
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: StyleConsts.padding),
      ],
    );
  }

  void onCancelTap() {
    Navigator.of(context).pop();
  }

  void onSelectTap() {
    try {
      if (_controller!.selectedRange != null) {
        if (_controller!.selectedRange!.startDate == null ||
            _controller!.selectedRange!.endDate == null) {
          AppUtil.showToast(locale!.pleaseSelectARangeOfDate);
        } else {
          if (_controller!.selectedRange!.startDate !=
              TimeUtil.zeroDateHours(widget.endDate!)) {
            AppUtil.showToast(
              locale!.fromDayShouldBeTheSameAsLastDayOfSwap,
            );
          } else {
            Navigator.of(context).pop();
            AppUtil.showLoading(context);
            context.read<TimeOperationBloc>().add(
                  PostExtendTimeEvent(
                    widget.userId,
                    {
                      "receiverUserId": widget.receiverUserId,
                      "senderUserId": widget.userId,
                      "swapId": widget.swapId,
                      "fromToDate": {
                        "from": TimeUtil.getDateOnly(
                            _controller!.selectedRange!.startDate!),
                        "to": TimeUtil.getDateOnly(
                            _controller!.selectedRange!.endDate!)
                      }
                    },
                  ),
                );
          }
        }
      } else {
        AppUtil.showToast(locale!.pleaseSelectARangeOfDate);
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
