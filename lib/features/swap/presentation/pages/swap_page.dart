import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../widgets/swap_requests/swap_requests_widget.dart';
import '../widgets/swap_swappings/swap_sawapping_widget.dart';
import '../widgets/swap_tabs_header.dart';

class SwapPage extends StatefulWidget {
  const SwapPage({
    Key? key,
  }) : super(key: key);
  @override
  State<SwapPage> createState() => _SwapPageState();
}

class _SwapPageState extends State<SwapPage>
    with TickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  TabController? tabController;

  AppLocalizations? locale;

  @override
  void initState() {
    super.initState();
    tabController = TabController(
      length: 2,
      vsync: this,
    );
  }

  @override
  void dispose() {
    tabController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    locale = AppLocalizations.of(context)!;

    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: locale!.swap,
        actions: const [],
        hasDivider: false,
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: locale!.swap,
        trailing: const Offstage(),
        hasDivider: false,
        heroTag: "SwapPage",
      ),
      body: Column(
        children: <Widget>[
          SwapTabsHeader(tabController: tabController, locale: locale!),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [
                SwapRequestsWidget(
                  tabController: tabController,
                ),
                const SwapSwappingWidget(),
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
