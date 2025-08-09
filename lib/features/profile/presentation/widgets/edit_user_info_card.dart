import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/validator.dart';
import 'input_base_widget.dart';

class EditUserInfoCard extends StatelessWidget {
  const EditUserInfoCard({
    Key? key,
    required GlobalKey<FormBuilderState> formKey,
    required GetStorageController? controller,
    required this.locale,
  })  : _formKey = formKey,
        _controller = controller,
        super(key: key);

  final GlobalKey<FormBuilderState> _formKey;
  final GetStorageController? _controller;
  final AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.margin,
        end: StyleConsts.margin,
        top: StyleConsts.margin,
        bottom: StyleConsts.padding,
      ),
      decoration: StyleConsts.universalDecoration,
      child: FormBuilder(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: StyleConsts.mediumMargin),
            InputBaseWidget(
              title: locale!.fullName,
              child: FormBuilderTextField(
                initialValue: _controller!.getFullName,
                name: "fullName",
                keyboardType: TextInputType.name,
                validator: (name) =>
                    Validator.validateNameProfile(locale, name!),
                maxLength: AppConsts.maxFieldLength,
                decoration: TextFieldDecoration.inputDecorationEdit(
                  context,
                  locale!.enterYourFullName,
                ),
              ),
            ),
            const SizedBox(height: StyleConsts.padding),
            InputBaseWidget(
              title: locale!.email,
              child: FormBuilderTextField(
                initialValue: _controller!.getEmail,
                name: "email",
                keyboardType: TextInputType.emailAddress,
                validator: (email) => Validator.validateEmai(
                  locale,
                  email,
                ),
                decoration: TextFieldDecoration.inputDecorationEdit(
                  context,
                  locale!.enterEmailOptional,
                ),
              ),
            ),
            const SizedBox(height: StyleConsts.padding),
            InputBaseWidget(
              title: locale!.bio,
              child: FormBuilderTextField(
                initialValue: _controller!.getBio,
                name: "bio",
                maxLines: 6,
                keyboardType: TextInputType.multiline,
                decoration: TextFieldDecoration.inputDecorationEdit(
                  context,
                  locale!.enterBioDetail,
                  verticalPadding: 8,
                ),
              ),
            ),
            const SizedBox(height: StyleConsts.padding),
            InputBaseWidget(
              title: locale!.favoriteCars,
              child: FormBuilderTextField(
                initialValue: _controller!.getFavoriteCars,
                name: "favoriteCars",
                maxLines: 6,
                keyboardType: TextInputType.multiline,
                validator: (value) {
                  if (value!.length > AppConsts.maxFieldLength) {
                    return locale!.youHaveReachedMax255;
                  } else {
                    return null;
                  }
                },
                decoration: TextFieldDecoration.inputDecorationEdit(
                  context,
                  locale!.enterFavoriteCars,
                  verticalPadding: 8,
                ),
              ),
            ),
            const SizedBox(height: StyleConsts.padding),
            InputBaseWidget(
              title: locale!.iAmOnSwappyFor,
              child: FormBuilderTextField(
                initialValue: _controller!.getIAmOnSwappyFor,
                name: "iAmOnSwappyFor",
                maxLines: 6,
                keyboardType: TextInputType.multiline,
                validator: (value) {
                  if (value!.length > AppConsts.maxFieldLength) {
                    return locale!.youHaveReachedMax255;
                  } else {
                    return null;
                  }
                },
                decoration: TextFieldDecoration.inputDecorationEdit(
                  context,
                  locale!.explainWhyYouAreOnSwappy,
                  verticalPadding: 8,
                ),
              ),
            ),
            const SizedBox(height: StyleConsts.padding),
            InputBaseWidget(
              title: locale!.swapRules,
              child: FormBuilderTextField(
                initialValue: _controller!.getUserRules,
                name: "rules",
                maxLines: 6,
                validator: (value) {
                  if (value!.length > AppConsts.maxFieldLength) {
                    return locale!.youHaveReachedMax255;
                  } else {
                    return null;
                  }
                },
                keyboardType: TextInputType.multiline,
                decoration: TextFieldDecoration.inputDecorationEdit(
                  context,
                  locale!.swapRuleDetail,
                  verticalPadding: 8,
                ),
              ),
            ),
            const SizedBox(height: StyleConsts.mediumMargin),
          ],
        ),
      ),
    );
  }
}
