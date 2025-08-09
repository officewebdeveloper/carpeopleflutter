import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../car_detail/presentation/pages/car_detail_page.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../home/presentation/widgets/default_car_item.dart';
import '../../../nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../bloc/bookmarked_ads_list_bloc.dart';
import 'bookmarked_cars_page.ui.dart';

// ignore: must_be_immutable
class BookmarkedCarsPage extends StatefulWidget {
  static const String routeName = '/bookmarkedCars';

  const BookmarkedCarsPage({Key? key}) : super(key: key);

  @override
  State<BookmarkedCarsPage> createState() => BookmarkedCarsPageController();
}

class BookmarkedCarsPageController extends State<BookmarkedCarsPage> {
  AppLocalizations? locale;

  BookmarkedAdsListBloc? getBookmarkedAdsBloc;

  GetStorageController? controller;

  late ScrollController scrollController;

  DefaultCarItem? defaultCarItem;

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
    Future.delayed(Duration.zero, () {
      getBookmarkedAdsBloc!.add(
        GetBookmarkedAdsListEvent(controller!.getUserId),
      );
      defaultCarItem = AppUtil.getDefaultCarItem(context);
    });

    scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);

    return BookmarkedCarsPageView(this);
  }

  void _initData(BuildContext context) {
    getBookmarkedAdsBloc = BlocProvider.of<BookmarkedAdsListBloc>(
      context,
      listen: false,
    );
    locale = AppLocalizations.of(context);
    controller = Get.put(GetStorageController());
  }

  Future<void> onRefresh(BuildContext context) async {
    getBookmarkedAdsBloc!.add(
      GetBookmarkedAdsListEvent(
        controller!.getUserId,
      ),
    );
  }

  void goToHomePage(BuildContext context) {
    Navigator.of(context).pop();
    context.read<NavManagerCubit>().changePage(0);
  }

  void onRetry(BuildContext context) {
    getBookmarkedAdsBloc!.add(GetBookmarkedAdsListEvent(
      controller!.getUserId,
    ));
  }

  void onBookmarkItemTap(BuildContext context, CarAd carAd) {
    Sentry.addBreadcrumb(
      Breadcrumb(
        level: SentryLevel.info,
        message: "User tapped on bookmarked car with id: ${carAd.id}",
      ),
    );
    List<Object?> carObjs = [
      carAd,
      null,
      null,
    ];
    Navigator.of(context).pushNamed(
      CarDetailPage.routeName,
      arguments: carObjs,
    );
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController) &&
        getBookmarkedAdsBloc!.hasMore) {
      getBookmarkedAdsBloc!.add(
        GetNextBookmarkedAdsListEvent(controller!.getUserId),
      );
    }
  }
}
