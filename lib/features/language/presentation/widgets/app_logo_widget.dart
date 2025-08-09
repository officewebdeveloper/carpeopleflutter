import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/text_styles.dart';

class AppLogoWidget extends StatelessWidget {
  const AppLogoWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 48),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              AppLocalizations.of(context)!.welcomeTo,
              style: TextStyles.textTitle.copyWith(fontFamily: 'IRANSans'),
            ),
            Text(
              '${AppLocalizations.of(context)!.swappy}!',
              style: TextStyles.textLogo,
            )
          ],
        ),
      ],
    );
  }
}
