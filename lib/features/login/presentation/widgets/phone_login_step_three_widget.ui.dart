import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/widget_view.dart';
import '../bloc/complete_user_signup_bloc.dart';
import 'agree_check_box.dart';
import 'complete_profile_button.dart';
import 'phone_login_step_three_widget.dart';
import 'user_name_input_field.dart';

class PhoneLoginStepThreeWidgetView extends WidgetView<
    PhoneLoginStepThreeWidget, PhoneLoginStepThreeWidgetController> {
  const PhoneLoginStepThreeWidgetView(PhoneLoginStepThreeWidgetController state,
      {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Align(
          alignment: Alignment.center,
          child: BlocConsumer<CompleteUserSignupBloc, CompleteUserSignupState>(
            listener: state.completeUserHandler,
            builder: (context, cusState) {
              return SizedBox(
                width: double.infinity,
                child: Column(
                  children: <Widget>[
                    const _LoginStepThreeHeader(),
                    UserNameInputField(
                      nameController: state.nameController,
                      formKey: state.formKey,
                    ),
                    AgreeCheckBox(
                      isChecked: state.isChecked,
                      onTap: state.onCheckBoxTap,
                    ),
                    CompleteProfileButton(
                      isActive: state.isChecked,
                      onCompleteProfileTap: state.onCompleteProfileTap,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _LoginStepThreeHeader extends StatelessWidget {
  const _LoginStepThreeHeader({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsetsDirectional.only(top: StyleConsts.largeMargin),
      child: Column(
        children: <Widget>[
          Text(
            locale.completeYourProfile,
            style: TextStyles.textMediumBold.copyWith(fontSize: 18),
          ),
          Container(
            width: 245,
            margin: const EdgeInsetsDirectional.only(top: StyleConsts.margin),
            child: Text(
              locale.completeProfileDetail,
              style: TextStyles.textMedium.copyWith(
                color: AppColors.textSubtitleColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
