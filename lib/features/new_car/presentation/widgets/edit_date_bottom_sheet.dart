import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';

class EditDateBottomSheet extends StatelessWidget {
  final int index;
  final VoidCallback onEditTap;
  final VoidCallback onDeleteTap;

  const EditDateBottomSheet({
    Key? key,
    required this.index,
    required this.onEditTap,
    required this.onDeleteTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return WillPopScope(
      onWillPop: AppUtil.onBottomSheetBackPressed,
      child: SafeArea(
        top: false,
        child: Container(
          alignment: Alignment.bottomCenter,
          margin: const EdgeInsetsDirectional.only(bottom: StyleConsts.margin),
          padding: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
          width: double.infinity,
          color: Colors.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              CustomCard(
                bottomPadding: 0,
                topPadding: 0,
                bottomMargin: 0,
                children: [
                  _EditButton(onEditTap: onEditTap, locale: locale),
                  const CustomDivider(),
                  _DeleteButton(onDeleteTap: onDeleteTap, locale: locale),
                ],
              ),
              Container(
                margin: const EdgeInsetsDirectional.only(
                  top: StyleConsts.margin,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius:
                        BorderRadius.circular(StyleConsts.borderRadius),
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(StyleConsts.padding),
                      child: Text(
                        locale.cancel,
                        style: TextStyles.textMedium.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _EditButton extends StatelessWidget {
  const _EditButton({
    Key? key,
    required this.onEditTap,
    required this.locale,
  }) : super(key: key);

  final VoidCallback onEditTap;
  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onEditTap,
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(StyleConsts.borderRadius),
            topRight: Radius.circular(StyleConsts.borderRadius)),
        child: Container(
          alignment: Alignment.center,
          margin: const EdgeInsetsDirectional.only(
            top: StyleConsts.padding,
            bottom: StyleConsts.padding,
          ),
          child: Text(
            locale.editDate,
            style: TextStyles.textMedium,
          ),
        ),
      ),
    );
  }
}

class _DeleteButton extends StatelessWidget {
  const _DeleteButton({
    Key? key,
    required this.onDeleteTap,
    required this.locale,
  }) : super(key: key);

  final VoidCallback onDeleteTap;
  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onDeleteTap,
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(StyleConsts.borderRadius),
            bottomRight: Radius.circular(StyleConsts.borderRadius),
          ),
          child: Container(
            alignment: Alignment.center,
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.padding,
              bottom: StyleConsts.padding,
            ),
            child: Text(
              locale.deleteDate,
              style: TextStyles.textMedium.copyWith(
                color: AppColors.colorRed,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
