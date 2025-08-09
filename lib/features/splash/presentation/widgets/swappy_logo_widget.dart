import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SwappyLogo extends StatelessWidget {
  const SwappyLogo({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      AppLocalizations.of(context)!.swappy,
      style: const TextStyle(
        fontSize: 43,
        color: Colors.white,
        fontFamily: 'FredokaOne',
      ),
    );
  }
}
