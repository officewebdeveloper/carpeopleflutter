import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../widgets/support_history_widget.dart';

class SupportPage extends StatefulWidget {
  static const String routeName = '/support';

  const SupportPage({Key? key}) : super(key: key);

  @override
  State<SupportPage> createState() => _SupportPageState();
}

class _SupportPageState extends State<SupportPage>
    with TickerProviderStateMixin {
  AppLocalizations? locale;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: locale!.support,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: locale!.support,
        leading: CustomBackButton(context),
      ),
      body: const SafeArea(
        child: SupportHistoryWidget(),
      ),
    );
  }
}
