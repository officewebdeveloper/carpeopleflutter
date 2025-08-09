import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_xlider/flutter_xlider.dart';
import 'package:persian_tools/persian_tools.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../data/models/kilometer_model.dart';
import '../cubit/filter_cubits/filter_car_kilometer_cubit.dart';

class KilometerWidget extends StatefulWidget {
  const KilometerWidget({
    Key? key,
    required this.updatedStatus,
  }) : super(key: key);

  final VoidCallback updatedStatus;

  @override
  State<KilometerWidget> createState() => _KilometerWidgetState();
}

class _KilometerWidgetState extends State<KilometerWidget> {
  AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    _locale = AppLocalizations.of(context);
    return BlocBuilder<FilterKilometerCubit, KilometerModel>(
      builder: (context, km) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              margin: const EdgeInsetsDirectional.only(
                start: StyleConsts.margin,
                top: StyleConsts.mediumMargin,
              ),
              child: Text(
                _locale!.kilometer,
                style: TextStyles.textMediumBold,
              ),
            ),
            Stack(
              children: [
                FlutterSlider(
                  values: [
                    km.min.toDouble(),
                    km.max.toDouble(),
                  ],
                  min: 0.0,
                  max: 300001.0,
                  step: const FlutterSliderStep(
                    step: 5000,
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
                            .read<FilterKilometerCubit>()
                            .setKilometerMin((lowerValue as double).toInt());
                      }

                      if (upperValue is! String) {
                        context
                            .read<FilterKilometerCubit>()
                            .setKilometerMax((upperValue as double).toInt());
                      }
                    });
                    widget.updatedStatus();
                  },
                  trackBar: FlutterSliderTrackBar(
                    activeTrackBarHeight: 12,
                    inactiveTrackBarHeight: 12,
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
                        const SizedBox(width: StyleConsts.margin),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Text(
                                    addCommas(km.min),
                                    style: TextStyles.textSmall.copyWith(
                                      color: AppColors.textSubtitleColor,
                                      fontSize: 8,
                                    ),
                                  ),
                                  Text(
                                    ' Kilometer',
                                    style: TextStyles.textSmall.copyWith(
                                      color: AppColors.textSubtitleColor,
                                      fontSize: 8,
                                    ),
                                  )
                                ],
                              ),
                              Row(
                                children: <Widget>[
                                  Text(
                                    km.max < 300001
                                        ? addCommas(km.max)
                                        : "300,000+",
                                    style: TextStyles.textSmall.copyWith(
                                      color: Colors.black,
                                      fontSize: 8,
                                    ),
                                  ),
                                  Text(
                                    ' Kilometer',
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
