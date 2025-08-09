import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/phone_login_step_cubit.dart';
import 'phone_login_page.ui.dart';

class PhoneLoginPage extends StatefulWidget {
  static const String routeName = '/phoneLogin';

  const PhoneLoginPage({Key? key}) : super(key: key);

  @override
  State<PhoneLoginPage> createState() => PhoneLoginPageController();
}

class PhoneLoginPageController extends State<PhoneLoginPage> {
  String? carId;

  @override
  Widget build(BuildContext context) {
    carId = ModalRoute.of(context)!.settings.arguments as String?;
    return PhoneLoginPageView(this);
  }

  Future<bool> onBackPressed() async {
    if (context.read<PhoneLoginStepCubit>().state == 2) {
      context.read<PhoneLoginStepCubit>().setStep(1);
      return false;
    } else {
      return true;
    }
  }
}
