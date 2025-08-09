import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_xlider/flutter_xlider.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../../data/models/year_model.dart';
import '../cubit/filter_cubits/filter_year_cubit.dart';

class YearWidget extends StatefulWidget {
  const YearWidget({
    Key? key,
    required this.updatedStatus,
  }) : super(key: key);

  final VoidCallback updatedStatus;

  @override
  State<YearWidget> createState() => _YearWidgetState();
}

class _YearWidgetState extends State<YearWidget> {
  AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    _locale = AppLocalizations.of(context);
    return BlocBuilder<FilterYearCubit, YearModel>(
      builder: (context, year) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              margin: const EdgeInsetsDirectional.only(
                start: 11,
                bottom: 0,
                top: 11,
              ),
              child: Text(
                _locale!.year,
                style: TextStyles.textMediumBold,
              ),
            ),
            Stack(
              children: [
                FlutterSlider(
                  values: [
                    year.min.toDouble(),
                    year.max.toDouble(),
                  ],
                  min: 1980.0,
                  max: (DateTime.now().year + 1).toDouble(),
                  step: const FlutterSliderStep(
                    step: 1,
                  ),
                  rangeSlider: true,
                  jump: true,
                  handlerAnimation:
                      const FlutterSliderHandlerAnimation(scale: 1),
                  handler: FlutterSliderHandler(
                    child: Container(),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: AppColors.accentColor),
                      shape: BoxShape.circle,
                    ),
                  ),
                  rightHandler: FlutterSliderHandler(
                    child: Container(),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: AppColors.accentColor),
                      shape: BoxShape.circle,
                    ),
                  ),
                  handlerHeight: 18,
                  handlerWidth: 18,
                  tooltip: FlutterSliderTooltip(
                    alwaysShowTooltip: false,
                    disabled: true,
                  ),
                  onDragging: (handlerIndex, lowerValue, upperValue) {
                    setState(() {
                      if (lowerValue is! String) {
                        context
                            .read<FilterYearCubit>()
                            .setYearMin((lowerValue as double).toInt());
                      }

                      if (upperValue is! String) {
                        context
                            .read<FilterYearCubit>()
                            .setYearMax((upperValue as double).toInt());
                      }
                    });
                    widget.updatedStatus();
                  },
                  trackBar: FlutterSliderTrackBar(
                    activeTrackBarHeight: 11,
                    inactiveTrackBarHeight: 11,
                    activeTrackBar: BoxDecoration(
                      color: AppColors.accentColor,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    inactiveTrackBar: BoxDecoration(
                      color: const Color(0xfff4f4f7),
                      borderRadius: BorderRadius.circular(10.5),
                      border: Border.all(
                        color: Colors.black.withOpacity(0.02),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    margin: const EdgeInsetsDirectional.only(top: 32),
                    child: Row(
                      children: [
                        const SizedBox(width: 14),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Text(
                                    year.min.toString(),
                                    style: TextStyles.textSmall.copyWith(
                                      color: Colors.black,
                                      fontSize: 8,
                                    ),
                                  ),
                                  Text(
                                    '',
                                    style: TextStyles.textSmall.copyWith(
                                      color: Colors.black,
                                      fontSize: 8,
                                    ),
                                  )
                                ],
                              ),
                              Row(
                                children: <Widget>[
                                  Text(
                                    year.max.toString(),
                                    style: TextStyles.textSmall.copyWith(
                                      color: Colors.black,
                                      fontSize: 8,
                                    ),
                                  ),
                                  Text(
                                    '',
                                    style: TextStyles.textSmall.copyWith(
                                      color: Colors.black,
                                      fontSize: 8,
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ],
        );
      },
    );
  }
}
