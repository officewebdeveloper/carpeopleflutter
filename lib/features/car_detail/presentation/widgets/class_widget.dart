import 'package:flutter/material.dart';
import 'package:persian_tools/persian_tools.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../home/domain/entities/car_class.dart';

class ClassWidget extends StatelessWidget {
  const ClassWidget({
    Key? key,
    required this.carClass,
  }) : super(key: key);

  final CarClass carClass;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          height: 1,
          decoration: StyleConsts.dividerDecoration,
        ),
        SizedBox(
          height: 38,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              Expanded(
                child: Container(
                  margin: const EdgeInsetsDirectional.only(top: 8, bottom: 8),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${AppLocalizations.of(context)!.className} ',
                          style: TextStyles.textMedium,
                        ),
                        Container(
                          width: 19,
                          height: 19,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.accentColor,
                          ),
                          child: Center(
                            child: Text(
                              (carClass.className ?? "-")
                                  .replaceAll("Class ", ""),
                              style: TextStyles.textSmallBold
                                  .copyWith(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                width: 1,
                height: 38,
                decoration: StyleConsts.dividerDecoration,
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsetsDirectional.only(top: 8, bottom: 8),
                  child: Center(
                    child: Text(
                      addCommas(carClass.lowPrice.toString()),
                      style: TextStyles.textMedium,
                    ),
                  ),
                ),
              ),
              Container(
                width: 1,
                height: 38,
                decoration: StyleConsts.dividerDecoration,
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsetsDirectional.only(top: 8, bottom: 8),
                  child: Center(
                    child: Text(
                      addCommas(carClass.highPrice.toString()),
                      style: TextStyles.textMedium,
                    ),
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
