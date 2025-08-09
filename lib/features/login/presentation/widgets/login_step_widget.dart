import 'package:flutter/material.dart';

import 'phone_login_step_one_widget.dart';
import 'phone_login_step_three_widget.dart';
import 'phone_login_step_two_widget.dart';

class LoginStepWidget extends StatelessWidget {
  const LoginStepWidget({
    Key? key,
    required this.step,
    required this.carId,
  }) : super(key: key);

  final int step;
  final String? carId;

  @override
  Widget build(BuildContext context) {
    switch (step) {
      case 1:
        return const PhoneLoginStepOneWidget();
      case 2:
        return PhoneLoginStepTwoWidget(
          id: carId,
        );
      case 3:
        return PhoneLoginStepThreeWidget(carId);
      default:
        return const PhoneLoginStepOneWidget();
    }
  }
}
