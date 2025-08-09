import 'package:flutter/material.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_icon.dart';

class FilterItemWidget extends StatelessWidget {
  const FilterItemWidget({
    Key? key,
    required this.title,
    required this.value,
    required this.items,
    required this.onChanged,
    this.removeTopMargin = false,
  }) : super(key: key);

  final String title;
  final String value;
  final List<String> items;
  final dynamic Function(String?) onChanged;
  final bool removeTopMargin;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          margin: EdgeInsetsDirectional.only(
            start: StyleConsts.margin,
            bottom: 2,
            top: removeTopMargin ? 0 : StyleConsts.mediumMargin,
          ),
          child: Text(
            title,
            style: TextStyles.textMediumBold,
          ),
        ),
        Container(
          decoration: StyleConsts.boxBorder,
          width: double.infinity,
          height: 48,
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              items: items
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e,
                        style: TextStyles.textMedium,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
              elevation: 8,
              value: value,
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              dropdownColor: Colors.white,
              icon: const CustomIcon(
                icon: AppIcons.dropdown,
                color: AppColors.selectiveInputIconColor,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
          ),
        ),
        // CustomDropdownButton(
        //   isDense: true,
        //   theMenuItemsWidth: (MediaQuery.of(context).size.width * 0.90) - 35,
        //   elevation: 8,
        //   value: value,
        //   items: [
        //     ...items
        //         .map(
        //           (e) => DropdownMenuItem(
        //             value: e,
        //             child: Text(e),
        //           ),
        //         )
        //         .toList(),
        //   ],
        //   onChanged: onChanged,
        // ),
      ],
    );
  }
}
