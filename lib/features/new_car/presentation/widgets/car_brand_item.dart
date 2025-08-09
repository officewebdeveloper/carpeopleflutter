import 'package:flutter/material.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';

class CarBrandItem extends StatelessWidget {
  final String? title;
  final Function()? onTap;

  const CarBrandItem({
    Key? key,
    required this.title,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.margin,
        end: StyleConsts.margin,
        bottom: StyleConsts.margin,
      ),
      height: StyleConsts.buttonHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
        color: AppColors.lightButtonBG,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
          child: Row(
            children: [
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title!,
                  style: TextStyles.textMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 12),
            ],
          ),
        ),
      ),
    );
  }
}
