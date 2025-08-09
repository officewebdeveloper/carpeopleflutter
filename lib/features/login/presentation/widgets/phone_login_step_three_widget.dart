import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../car_detail/presentation/pages/shared_car_detail_page.dart';
import '../../../nav_manager/presentation/pages/nav_manager.dart';
import '../bloc/complete_user_signup_bloc.dart';
import 'phone_login_step_three_widget.ui.dart';

class PhoneLoginStepThreeWidget extends StatefulWidget {
  final String? carId;

  const PhoneLoginStepThreeWidget(this.carId, {Key? key}) : super(key: key);

  @override
  State<PhoneLoginStepThreeWidget> createState() =>
      PhoneLoginStepThreeWidgetController();
}

class PhoneLoginStepThreeWidgetController
    extends State<PhoneLoginStepThreeWidget> {
  bool isChecked = true;

  final formKey = GlobalKey<FormBuilderState>();

  late CompleteUserSignupBloc completeUserSignupBloc;

  TextEditingController? nameController;

  AppLocalizations? locale;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
  }

  @override
  void dispose() {
    nameController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);

    return PhoneLoginStepThreeWidgetView(this);
  }

  void _initData(BuildContext context) {
    locale = AppLocalizations.of(context);
    completeUserSignupBloc = BlocProvider.of<CompleteUserSignupBloc>(
      context,
      listen: false,
    );
  }

  void onCompleteProfileTap() {
    formKey.currentState!.save();
    if (formKey.currentState!.validate()) {
      FocusManager.instance.primaryFocus?.unfocus();
      if (isChecked) {
        AppUtil.showLoading(context);
        completeUserSignupBloc.add(
          PostCompleteUserSignUpEvent(
            controller.getUserId,
            AppUtil.capitalizeName(nameController!.text.trim()),
            controller.getPhoneNumber,
          ),
        );
      } else {
        AppUtil.showToast(
          locale!.agreeWithTermsAndConditions,
        );
      }
    }
  }

  void onCheckBoxTap() {
    setState(() {
      isChecked = !isChecked;
    });
  }

  void completeUserHandler(
    BuildContext context,
    CompleteUserSignupState state,
  ) {
    if (state is CompleteUserSignupError) {
      Navigator.of(context).pop();
      AppUtil.showFailureToast(context, state.failure);
    }

    if (state is CompleteUserSignupLoaded) {
      Navigator.of(context).pop();
      controller.updateIsLoggedIn(true);
      controller.updateUserInfo(user: state.user);
      FirebaseUtil.updateUserDataInFirebase();
      controller.updateDefaultCar(0);
      controller.updateDefaultCarId("");
      controller.updateDefaultCarStatus(0);
      Sentry.addBreadcrumb(Breadcrumb(message: 'User completed sign up'));
      if (widget.carId == null) {
        Navigator.of(context).pushReplacementNamed(NavManager.routeName);
      } else {
        Navigator.of(context).pushReplacementNamed(
          SharedCarDetailPage.routeName,
          arguments: widget.carId,
        );
      }
    }
  }
}
