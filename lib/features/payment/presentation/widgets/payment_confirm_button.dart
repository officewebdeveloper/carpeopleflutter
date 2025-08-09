import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/widgets/custom_footer.dart';

class PaymentConfirmButton extends StatelessWidget {
  const PaymentConfirmButton({
    Key? key,
    required this.locale,
    required this.onConfirmTap,
  }) : super(key: key);

  final AppLocalizations locale;
  final VoidCallback onConfirmTap;

  @override
  Widget build(BuildContext context) {
    return CustomFooter(onTap: onConfirmTap, title: locale.confirm);
  }
}
