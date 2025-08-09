import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SwappyMotto extends StatelessWidget {
  const SwappyMotto({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(top: 16),
      child: Text(
        AppLocalizations.of(context)!.swappySlogan,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          fontFamily: 'IRANSans',
          color: Color(0xf9ffffff),
        ),
      ),
    );
  }
}
