import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/enums/confirmation_action.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../home/presentation/bloc/car_ad_bloc.dart';
import '../../../my_ads/presentation/bloc/my_ads_bloc.dart';
import '../../../my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../../nav_manager/presentation/pages/nav_manager.dart';
import '../../../new_car/presentation/bloc/new_add_blocs/start_ad_bloc.dart';
import '../../../profile/presentation/bloc/bookmarked_ads_list_bloc.dart';
import '../../../swap/presentation/pages/swap_request_page.dart';
import '../../domain/entities/ad_price.dart';
import '../bloc/ad_prices_and_comments_bloc.dart';
import '../bloc/bookmark_ad_bloc.dart';
import 'shared_car_detail_page.ui.dart';

// ignore: must_be_immutable
class SharedCarDetailPage extends StatefulWidget {
  static const String routeName = '/showCarDetail';

  const SharedCarDetailPage({
    Key? key,
  }) : super(key: key);

  @override
  SharedCarDetailPageController createState() =>
      SharedCarDetailPageController();
}

class SharedCarDetailPageController extends State<SharedCarDetailPage> {
  AppLocalizations? locale;
  late CarAdBloc carAdBloc;

  bool carDetailMore = false;

  GetStorageController? controller;

  CarAd? carAd;
  String? carId;

  SwiperController? swiperController;

  late BookmarkAdBloc bookmarkAdBloc;
  late AdPricesAndCommentsBloc pricesBloc;
  List<AdPrice>? myCars;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  void _initComponent() {
    controller = Get.put(GetStorageController());
    swiperController = SwiperController();
    Future.delayed(Duration.zero, () {
      carAdBloc = BlocProvider.of<CarAdBloc>(
        context,
        listen: false,
      );
      BlocProvider.of<MyAdsListBloc>(context, listen: false).add(
        GetMyAdsListEvent(controller!.getUserId),
      );
      BlocProvider.of<MyAdsBloc>(context, listen: false).add(
        GetMyAdsEvent(controller!.getUserId),
      );
      carAdBloc.add(GetCarAdEvent(
        carId,
        controller!.getDefaultCarId,
        controller!.getUserId,
      ));
      bookmarkAdBloc = BlocProvider.of<BookmarkAdBloc>(
        context,
        listen: false,
      );

      bookmarkAdBloc.add(const RefreshBookmarkAdEvent());
    });
  }

  @override
  void dispose() {
    swiperController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    carId = ModalRoute.of(context)!.settings.arguments as String?;

    pricesBloc =
        BlocProvider.of<AdPricesAndCommentsBloc>(context, listen: false);

    locale = AppLocalizations.of(context);

    return SharedCarDetailPageView(this);
  }

  void bookmarkAdStateHandler(
      BuildContext context, BookmarkAdState bookmarkState) {
    if (bookmarkState is BookmarkAdError) {
      AppUtil.showFailureToast(context, bookmarkState.failure);
    }

    if (bookmarkState is BookmarkAdLoaded) {
      BlocProvider.of<BookmarkedAdsListBloc>(context, listen: false).add(
        GetBookmarkedAdsListEvent(
          controller!.getUserId,
        ),
      );
    }
  }

  void onCarImageTap(int index) {
    swiperController!.move(index);
  }

  Future<bool> onBackPressed() async {
    if (kIsIOS) {
      return true;
    } else {
      Navigator.of(context).pushNamedAndRemoveUntil(
          NavManager.routeName, (Route<dynamic> route) => false);
      return false;
    }
  }

  void carAdStateHandler(BuildContext context, CarAdState carAdState) {
    if (carAdState is CarAdError) {
      AppUtil.showFailureToast(context, carAdState.failure);
    }

    if (carAdState is CarAdLoaded) {
      if (carAdState.carAd.user!.id != controller!.getUserId) {
        pricesBloc.add(
          GetAdPricesAndCommentsEvent(
            carAdState.carAd.id,
            controller!.getUserId,
            carAdState.carAd.user!.id!,
          ),
        );
      }
    }
  }

  void onRetry() {
    carAdBloc.add(
      GetCarAdEvent(
        carId,
        controller!.getDefaultCarId,
        controller!.getUserId,
      ),
    );
  }

  void onPricesRetry(String carId, String commentsUserId) {
    pricesBloc.add(
      GetAdPricesAndCommentsEvent(
        carId,
        controller!.getUserId,
        commentsUserId,
      ),
    );
  }

  void updateMyCars(List<AdPrice> adPrices) {
    myCars = adPrices;
  }

  void onSwapTap() {
    final MyAdsListState ssState = context.read<MyAdsListBloc>().state;
    if (ssState is MyAdsListLoaded) {
      if (ssState.myAdsList.isNotEmpty) {
        bool hasAnyPublished = false;
        for (var carAdItem in ssState.myAdsList) {
          if (carAdItem.status == 1) {
            hasAnyPublished = true;
          }
        }

        if (hasAnyPublished) {
          Navigator.of(context).pushNamed(
            SwapRequestPage.routeName,
            arguments: carAd,
          );
        } else {
          AppUtil.showConfirmBottomSheet(
            context,
            confirmationAction: ConfirmationAction.confirm,
            title: locale!.swapRequest,
            message: locale!.youDoNotHaveAnyPublishedCars,
            yesTitle: locale!.yes,
            noTitle: locale!.no,
            yesAction: () {
              Navigator.of(context).pop();
              AppUtil.showLoading(context);
              context.read<StartAdBloc>().add(
                    GetStartAdEvent(
                      controller!.getUserId,
                      2,
                    ),
                  );
            },
            noAction: () {},
          );
        }
      } else {
        AppUtil.showConfirmBottomSheet(
          context,
          confirmationAction: ConfirmationAction.confirm,
          title: locale!.swapRequest,
          message: locale!.youDoNotHaveAnyPublishedCars,
          yesTitle: locale!.yes,
          noTitle: locale!.no,
          yesAction: () {
            Navigator.of(context).pop();
            AppUtil.showLoading(context);
            context.read<StartAdBloc>().add(
                  GetStartAdEvent(
                    controller!.getUserId,
                    2,
                  ),
                );
          },
          noAction: () {},
        );
      }
    } else {
      AppUtil.showToast(
        locale!.failedToGetYourAdsTryAgainLater,
      );
    }
  }

  void updateCarAd(CarAd newCarAd) {
    carAd = newCarAd;
  }
}

class MyBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}
