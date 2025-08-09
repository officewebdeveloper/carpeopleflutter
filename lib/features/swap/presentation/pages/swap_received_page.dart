import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../domain/entities/swap_request.dart';
import 'swap_received_page.ui.dart';

/*
  Opened when a received swap request is clicked
*/
class SwapReceivedPage extends StatefulWidget {
  static const String routeName = '/swapReceived';

  const SwapReceivedPage({Key? key}) : super(key: key);

  @override
  State<SwapReceivedPage> createState() => SwapReceivedPageController();
}

class SwapReceivedPageController extends State<SwapReceivedPage> {
  AppLocalizations? locale;
  int step = 1;

  String? title;

  SwapRequest? request;

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);
    request = ModalRoute.of(context)!.settings.arguments as SwapRequest?;

    title = step == 1 ? locale!.swapRequest : locale!.conditionOfMyCar;

    return SwapReceivedPageView(this);
  }

  goBack() {
    setState(() {
      step = 1;
    });
  }

  goToNextPage() {
    setState(() {
      step = 2;
    });
  }
}
