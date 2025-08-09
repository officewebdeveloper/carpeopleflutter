import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../profile/presentation/bloc/get_user_info_bloc.dart';
import '../bloc/withdraws_bloc.dart';
import 'withdraw_page.ui.dart';

class WithdrawPage extends StatefulWidget {
  static const String routeName = '/withDraw';

  const WithdrawPage({Key? key}) : super(key: key);

  @override
  State<WithdrawPage> createState() => WithdrawPageController();
}

class WithdrawPageController extends State<WithdrawPage>
    with TickerProviderStateMixin {
  late WithdrawsBloc withdrawsBloc;
  late GetStorageController controller;
  TabController? tabController;
  late GetUserInfoBloc getUserInfoBloc;
  AppLocalizations? locale;
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  @override
  void dispose() {
    tabController!.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _initData();

    return WithdrawPageView(this);
  }

  void _initComponent() {
    controller = Get.put(GetStorageController());
    scrollController = ScrollController();

    Future.delayed(Duration.zero, () {
      withdrawsBloc = BlocProvider.of<WithdrawsBloc>(context, listen: false);
      getUserInfoBloc =
          BlocProvider.of<GetUserInfoBloc>(context, listen: false);
      getUserInfoBloc.add(GetUserInfoByIdEvent(controller.getUserId));
      withdrawsBloc.add(GetWithdrawsEvent(
        controller.getUserId,
      ));
    });
    scrollController.addListener(_onScroll);
  }

  void onRetry() {
    getUserInfoBloc.add(
      GetUserInfoByIdEvent(controller.getUserId),
    );
    withdrawsBloc.add(GetWithdrawsEvent(
      controller.getUserId,
    ));
  }

  void _initData() {
    locale = AppLocalizations.of(context)!;
    int? initialIndex = ModalRoute.of(context)!.settings.arguments as int?;

    if (initialIndex != null) {
      tabController = TabController(
        length: 2,
        vsync: this,
        initialIndex: initialIndex,
      );
    } else {
      tabController = TabController(
        length: 2,
        vsync: this,
      );
    }
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController) && withdrawsBloc.hasMore) {
      withdrawsBloc.add(GetNextWithdrawsEvent(
        controller.getUserId,
      ));
    }
  }
}
