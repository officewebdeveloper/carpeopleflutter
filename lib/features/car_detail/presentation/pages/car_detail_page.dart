import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:swappy/core/enums/alert_type.dart';
import 'package:swappy/core/widgets/custom_alert_sheet.dart';

import '../../../../core/enums/confirmation_action.dart';
import '../../../../core/enums/delete_source.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../home/presentation/bloc/car_ad_bloc.dart';
import '../../../my_ads/data/models/tag_model.dart';
import '../../../my_ads/presentation/bloc/delete_ad_bloc.dart';
import '../../../my_ads/presentation/bloc/my_ads_bloc.dart';
import '../../../my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../../new_car/presentation/bloc/new_add_blocs/start_ad_bloc.dart';
import '../../../profile/presentation/bloc/bookmarked_ads_list_bloc.dart';
import '../../../swap/presentation/pages/swap_request_page.dart';
import '../bloc/ad_prices_and_comments_bloc.dart';
import '../bloc/bookmark_ad_bloc.dart';
import 'car_detail_page.ui.dart';

class CarDetailPage extends StatefulWidget {
  static const String routeName = '/carDetailPage';

  const CarDetailPage({
    Key? key,
    required this.carAd,
    required this.infoTag,
    required this.isFromReceivedPage,
  }) : super(key: key);
  final CarAd? carAd;
  final TagModel? infoTag;
  final bool? isFromReceivedPage;

  @override
  CarDetailPageController createState() => CarDetailPageController();
}

class CarDetailPageController extends State<CarDetailPage> {
  TagModel? infoTag;

  bool carDetailMore = false;
  bool showBookmark = false;

  CarAd? carAd;

  bool? isFromReceivedPage;

  SwiperController? swiperController;

  late GetStorageController controller;
  AdPricesAndCommentsBloc? pricesBloc;
  //List<AdPrice> _myCars;

  @override
  void initState() {
    super.initState();
    swiperController = SwiperController();
    controller = Get.put(GetStorageController());

    carAd = widget.carAd;
    infoTag = widget.infoTag;
    isFromReceivedPage = widget.isFromReceivedPage;

    Future.delayed(Duration.zero, () {
      pricesBloc =
          BlocProvider.of<AdPricesAndCommentsBloc>(context, listen: false);

      if (infoTag == null || carAd!.user!.id != controller.getUserId) {
        pricesBloc!.add(GetAdPricesAndCommentsEvent(
          carAd!.id,
          controller.getUserId,
          carAd!.user!.id!,
        ));
      }
      BlocProvider.of<CarAdBloc>(
        context,
        listen: false,
      ).add(GetCarAdEvent(
        carAd!.id,
        controller.getDefaultCarId,
        controller.getUserId,
      ));
    });
  }

  bool isFirstLoad = true;

  @override
  void dispose() {
    swiperController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CarDetailPageView(this);

  void carAdStateHandler(BuildContext context, CarAdState state) {
    if (state is CarAdLoaded) {
      setState(() {
        carAd = state.carAd;
        showBookmark = true;
      });
    }
  }

  void deleteAdHandler(DeleteAdState deleteState) {
    if (deleteState is DeleteAdError) {
      if (deleteState.source == DeleteSource.carDetail) {
        Navigator.of(context).pop();
        AppUtil.showToast(deleteState.errorMessage);
      }
    }

    if (deleteState is DeleteAdLoaded) {
      if (deleteState.source == DeleteSource.carDetail) {
        AppUtil.updateDefaultCar(context, deleteState.myAdsList);
        Navigator.pop(context);
        Navigator.pop(context);
        AppUtil.showToast(AppLocalizations.of(context)!.adDeleted);
        context.read<MyAdsBloc>().add(
              GetMyAdsEvent(controller.getUserId),
            );
        context.read<MyAdsListBloc>().add(
              GetMyAdsListEvent(controller.getUserId),
            );
        AppUtil.getAds(context);
      }
    }
  }

  void onCarImageTap(int index) {
    swiperController!.move(index);
  }

  void bookmarkAdStateHandler(
    BuildContext context,
    BookmarkAdState bookmarkState,
  ) {
    if (bookmarkState is BookmarkAdError) {
      AppUtil.showFailureToast(context, bookmarkState.failure);
    }

    if (bookmarkState is BookmarkAdLoaded) {
      BlocProvider.of<BookmarkedAdsListBloc>(context, listen: false).add(
        GetBookmarkedAdsListEvent(
          controller.getUserId,
        ),
      );
    }
  }

  void onSwapTap() {
    AppLocalizations locale = AppLocalizations.of(context)!;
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
          showModalBottomSheet(
            context: context,
            backgroundColor: Colors.transparent,
            isScrollControlled: true,
            builder: (_) => CustomAlertSheet(
              alertType: AlertType.warning,
              title: locale.carValueWillShowAfterReview,
              description: locale.yourCarIsNotReviewedYet,
              btnTap: () => Navigator.pop(context),
              btnTitle: locale.ok,
            ),
          );
        }
      } else {
        AppUtil.showConfirmBottomSheet(
          context,
          confirmationAction: ConfirmationAction.confirm,
          title: locale.swapRequest,
          message: locale.youDoNotHaveAnyPublishedCars,
          yesTitle: locale.yes,
          noTitle: locale.no,
          yesAction: () {
            Navigator.of(context).pop();
            AppUtil.showLoading(context);
            context.read<StartAdBloc>().add(
                  GetStartAdEvent(
                    controller.getUserId,
                    2,
                  ),
                );
          },
          noAction: () {},
        );
      }
    } else {
      AppUtil.showToast(
        locale.failedToGetYourAdsTryAgainLater,
      );
    }
  }
}

class MyBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}
