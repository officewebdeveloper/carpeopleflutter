import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/cubit/locale_cubit.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';

class SelectLanguageBottomSheet extends StatelessWidget {
  const SelectLanguageBottomSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final controller = Get.put(GetStorageController());
    return WillPopScope(
      onWillPop: AppUtil.onBottomSheetBackPressed,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: StyleConsts.margin,
              ),
              child: CustomCard(
                width: double.infinity,
                bottomPadding: 0,
                topPadding: 0,
                bottomMargin: 0,
                children: [
                  _SwedishLanguageButton(controller: controller),
                  const CustomDivider(),
                  _EnglishLanguageButton(controller: controller),
                ],
              ),
            ),
            _CancelButton(locale: locale)
          ],
        ),
      ),
    );
  }
}

class _CancelButton extends StatelessWidget {
  const _CancelButton({
    Key? key,
    required this.locale,
  }) : super(key: key);

  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.all(StyleConsts.margin),
      width: double.infinity,
      height: StyleConsts.buttonHeight,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius)),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
          onTap: () {
            Navigator.of(context).pop();
          },
          child: Center(
            child: Text(
              locale.cancel,
              style: TextStyles.textMedium
                  .copyWith(color: AppColors.textSubtitleColor),
            ),
          ),
        ),
      ),
    );
  }
}

class _SwedishLanguageButton extends StatelessWidget {
  const _SwedishLanguageButton({
    Key? key,
    required this.controller,
  }) : super(key: key);

  final GetStorageController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          // TODO: Enable Swedish button
          onTap: () {
            Navigator.of(context).pop();
            controller.updateLanguage('sv');
            BlocProvider.of<LocaleCubit>(context).setLocale('sv');
          },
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
              'Svenska',
              style: TextStyles.textMedium,
            ),
          ),
        ),
      ),
    );
  }
}

class _EnglishLanguageButton extends StatelessWidget {
  const _EnglishLanguageButton({
    Key? key,
    required this.controller,
  }) : super(key: key);

  final GetStorageController controller;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.of(context).pop();
          controller.updateLanguage('en');
          context.read<LocaleCubit>().setLocale('en');
          // Phoenix.rebirth(context);
        },
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(StyleConsts.borderRadius),
          topRight: Radius.circular(StyleConsts.borderRadius),
        ),
        child: Container(
          alignment: Alignment.center,
          margin: const EdgeInsetsDirectional.only(
            top: StyleConsts.padding,
            bottom: StyleConsts.padding,
          ),
          child: Text(
            'English',
            style: TextStyles.textMedium,
          ),
        ),
      ),
    );
  }
}
