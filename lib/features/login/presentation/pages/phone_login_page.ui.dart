import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/widget_view.dart';
import '../cubit/phone_login_step_cubit.dart';
import '../widgets/login_step_widget.dart';
import 'phone_login_page.dart';

class PhoneLoginPageView
    extends WidgetView<PhoneLoginPage, PhoneLoginPageController> {
  const PhoneLoginPageView(PhoneLoginPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: state.onBackPressed,
      child: AdaptiveScaffold(
        appBar: AppBar(
          toolbarHeight: 0,
          backgroundColor: AppColors.primaryColorDark,
          elevation: 0,
        ),
        cupertinoNavBar: null,
        body: BlocBuilder<PhoneLoginStepCubit, int>(
          builder: (context, step) {
            return KeyboardDismisser(
              child: AnimatedSwitcher(
                duration: const Duration(
                  milliseconds: AppConsts.animationDefault,
                ),
                switchInCurve: Curves.bounceIn,
                child: LoginStepWidget(step: step, carId: state.carId),
              ),
            );
          },
        ),
      ),
    );
  }
}
