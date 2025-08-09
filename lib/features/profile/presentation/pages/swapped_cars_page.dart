import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../bloc/swap_history_bloc.dart';
import 'swapped_cars_page.ui.dart';

class SwappedCarsPage extends StatefulWidget {
  static const String routeName = '/swappedCars';

  const SwappedCarsPage({Key? key}) : super(key: key);

  @override
  State<SwappedCarsPage> createState() => SwappedCarsPageController();
}

class SwappedCarsPageController extends State<SwappedCarsPage> {
  AppLocalizations? locale;

  late SwapHistoryBloc swapHistoryBloc;
  late GetStorageController controller;
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    swapHistoryBloc = BlocProvider.of<SwapHistoryBloc>(
      context,
      listen: false,
    );
    locale = AppLocalizations.of(context);

    return SwappedCarsPageView(this);
  }

  void _initComponent() {
    controller = Get.put(GetStorageController());
    scrollController = ScrollController();
    Future.delayed(
      Duration.zero,
      () {
        controller = Get.put(GetStorageController());

        swapHistoryBloc.add(GetSwapHistoryEvent(
          controller.getUserId,
        ));
      },
    );

    scrollController.addListener(_onScroll);
  }

  void onRetry() {
    swapHistoryBloc.add(GetSwapHistoryEvent(
      controller.getUserId,
    ));
  }

  Future<void> onRefresh() async {
    swapHistoryBloc.add(GetSwapHistoryEvent(
      controller.getUserId,
    ));
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController) && swapHistoryBloc.hasMore) {
      swapHistoryBloc.add(GetNextSwapHistoryEvent(
        controller.getUserId,
      ));
    }
  }
}
