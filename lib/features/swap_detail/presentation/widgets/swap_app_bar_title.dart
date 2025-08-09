import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/text_styles.dart';

class SwapAppBarTitle extends StatelessWidget {
  const SwapAppBarTitle({
    Key? key,
    required AppLocalizations? locale,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsetsDirectional.only(top: 5, start: 8),
        width: double.infinity,
        alignment: Alignment.center,
        child: Text(
          _locale!.swapDetail,
          style: TextStyles.textExtraLargeBold.copyWith(fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
