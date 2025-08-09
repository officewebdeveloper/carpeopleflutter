import 'package:flutter/material.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';

class SwapProgressBar extends StatelessWidget {
  const SwapProgressBar({
    Key? key,
    required this.title,
    required this.description,
    required this.color,
    required this.percent,
  }) : super(key: key);

  final List<Widget> title;
  final String description;
  final Color color;
  final double percent;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: StyleConsts.mediumMargin,
      ),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: title,
              ),
              Text(
                description,
                style: TextStyles.textExtraSmallBold.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSubtitleColor,
                ),
              )
            ],
          ),
          Container(
            margin: const EdgeInsetsDirectional.only(
              top: 10.0,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    Container(
                      height: 6,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: const Color(0xfff5f5f5)),
                    ),
                    Container(
                      height: 6,
                      width: (constraints.maxWidth / 100) * percent,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4), color: color),
                    )
                  ],
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
