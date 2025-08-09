import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_icon.dart';

class SearchField extends StatelessWidget {
  const SearchField({
    Key? key,
    required this.homeSearchController,
    required this.onSearchEditingComplete,
    required this.focusNode,
  }) : super(key: key);

  final TextEditingController? homeSearchController;
  final VoidCallback onSearchEditingComplete;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      width: double.maxFinite,
      margin: EdgeInsetsDirectional.only(
        start: kIsIOS ? 0 : 10,
        end: kIsIOS ? 0 : 10,
      ),
      duration: const Duration(milliseconds: AppConsts.animationDefault),
      key: UniqueKey(),
      height: 36,
      child: TextField(
        controller: homeSearchController,
        focusNode: focusNode,
        keyboardType: TextInputType.text,
        style: TextStyles.textSmall,
        textInputAction: TextInputAction.search,
        onEditingComplete: onSearchEditingComplete,
        decoration: TextFieldDecoration.inputDecorationIcon(
            context,
            AppLocalizations.of(context)!.search,
            const CustomIcon(
              icon: AppIcons.search,
              size: 16,
              color: AppColors.textSubtitleColor,
            ),
            GestureDetector(
              onTap: () {
                homeSearchController!.clear();
              },
              child: Icon(
                MdiIcons.close,
                color: AppColors.textSubtitleColor,
                size: 18,
              ),
            ),
            hintStyle: TextStyles.textSmall
                .copyWith(color: AppColors.hintInputTextColor)),
      ),
    );
  }
}
