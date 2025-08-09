import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:swappy/core/app_constants/app_consts.dart';
import 'package:swappy/core/colors/app_colors.dart';
import 'package:swappy/core/styles/style_consts.dart';
import 'package:swappy/core/styles/text_field_decoration.dart';
import 'package:swappy/core/styles/text_styles.dart';
import 'package:swappy/core/util/app_util.dart';
import 'package:swappy/core/widgets/bottom_sheet_handle.dart';
import 'package:swappy/core/widgets/custom_button.dart';
import 'package:swappy/core/widgets/custom_divider.dart';

class ChangeUrlBottomSheet extends StatefulWidget {
  const ChangeUrlBottomSheet({Key? key}) : super(key: key);

  @override
  State<ChangeUrlBottomSheet> createState() => _ChangeUrlBottomSheetState();
}

class _ChangeUrlBottomSheetState extends State<ChangeUrlBottomSheet> {
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();
  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;

    return WillPopScope(
      onWillPop: AppUtil.onBottomSheetBackPressed,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: AppConsts.animationDefault),
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: SingleChildScrollView(
          controller: ModalScrollController.of(context),
          child: Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(StyleConsts.bottomSheetRadius),
                topRight: Radius.circular(StyleConsts.bottomSheetRadius),
              ),
              color: Colors.white,
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const BottomSheetHandle(),
                  const SizedBox(height: StyleConsts.padding),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      _Header(locale: locale),
                      _UrlInputField(formKey: formKey),
                      const CustomDivider(
                        verticalMargin: VerticalMargin.symmetric(
                          margin: StyleConsts.padding,
                        ),
                      ),
                      CustomButton(
                        onTap: onOkTap,
                        title: "Change URL",
                        width: double.maxFinite,
                        margin: const EdgeInsetsDirectional.only(
                          start: StyleConsts.padding,
                          end: StyleConsts.padding,
                          bottom: StyleConsts.padding,
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void onOkTap() {
    formKey.currentState!.save();
    if (formKey.currentState!.validate()) {
      Navigator.pop<String>(
        context,
        formKey.currentState?.fields['url']?.value as String?,
      );
    }
  }
}

class _UrlInputField extends StatelessWidget {
  const _UrlInputField({
    Key? key,
    required this.formKey,
  }) : super(key: key);

  final GlobalKey<FormBuilderState> formKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.margin,
              bottom: StyleConsts.margin,
            ),
            child: Text(
              "Url",
              style: TextStyles.textMediumBold,
            ),
          ),
          FormBuilder(
            key: formKey,
            child: FormBuilderTextField(
              name: 'url',
              maxLines: 1,
              maxLength: 500,
              validator: (value) {
                if (value != null && value.isNotEmpty) {
                  return null;
                } else {
                  return "Please enter url";
                }
              },
              keyboardType: TextInputType.name,
              style: TextStyles.textSmall,
              decoration: TextFieldDecoration.inputDecoration(
                context,
                "Please enter new url",
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    Key? key,
    required this.locale,
  }) : super(key: key);

  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Container(
              margin: const EdgeInsetsDirectional.only(
                bottom: StyleConsts.textMargin,
              ),
              child: Text(
                "Update url",
                style: TextStyles.textTitleMediumBold,
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Text(
              "Enter desired api url",
              style: TextStyles.textMedium.copyWith(
                color: AppColors.textSubtitleColor,
              ),
            ),
          ],
        ),
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(margin: StyleConsts.padding),
        )
      ],
    );
  }
}
