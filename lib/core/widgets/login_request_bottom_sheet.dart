import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../app_constants/app_images.dart';
import 'custom_bottom_sheet.dart';
import 'custom_error_widget.dart';

class LoginRequestBottomSheet extends StatelessWidget {
  const LoginRequestBottomSheet({
    Key? key,
    required this.onLoginTap,
  }) : super(key: key);

  final VoidCallback onLoginTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return CustomBottomSheet(
      children: [
        CustomErrorWidget(
          svgImage: AppImages.vectorLogin,
          svgWidth: 164,
          svgHeight: 164,
          title: locale!.loginToYourAccount,
          message: locale.toAccessThisPageYouMustLoginOrSignup,
          firstButtonTitle: locale.loginOrSignup,
          firstOnTap: onLoginTap,
        )
      ],
    );
  }
}
