import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swappy/core/util/app_util.dart';
import 'package:swappy/core/widgets/custom_refreshable_list.dart';
import 'package:swappy/features/my_ads/data/models/tag_model.dart';
import 'package:swappy/features/my_ads/presentation/widgets/ad_car_cards.dart';
import 'package:swappy/features/my_ads/presentation/widgets/car_ad_tag_widget.dart';
import 'package:swappy/features/swap/presentation/bloc/get_swap_requests_bloc.dart';
import 'package:swappy/features/swap/presentation/bloc/swap_live_bloc.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/refreshable_error_widget.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../new_car/presentation/bloc/new_add_blocs/start_ad_bloc.dart';
import '../bloc/delete_ad_bloc.dart';
import '../bloc/my_ads_bloc.dart';
import 'my_ads_page.dart';

class MyAdsPageView extends WidgetView<MyAdsPage, MyAdsPageController> {
  const MyAdsPageView(MyAdsPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      // floatingActionButton: MyAdsFAB(
      //   onStartAdTap: state.onStartAdTap,
      //   fabStartAdHandler: state.fabStartAdHandler,
      // ),
      body: Column(
        children: <Widget>[
          kIsIOS
              ? IOSNavigationBar(
                  title: state.locale!.navMyAds,
                  leading: const IconButton(
                    onPressed: null,
                    icon: Icon(
                      Icons.clear,
                      color: Colors.transparent,
                    ),
                  ),
                  trailing: state.carAd != null
                      ? IconButton(
                          icon: const CustomIcon(
                            icon: AppIcons.menuDot,
                            size: StyleConsts.iconSize,
                          ),
                          onPressed: state.onMenuTap,
                        )
                      : const IconButton(
                          onPressed: null,
                          icon: Icon(
                            Icons.clear,
                            color: Colors.transparent,
                          ),
                        ),
                  heroTag: "MyAdsPage",
                )
              : SafeArea(
                  bottom: false,
                  left: false,
                  right: false,
                  child: SizedBox(
                    height: 56,
                    child: AndroidAppBar(
                      title: state.locale!.navMyAds,
                      leading: const IconButton(
                        onPressed: null,
                        icon: Icon(
                          Icons.clear,
                          color: Colors.transparent,
                        ),
                      ),
                      actions: [
                        if (state.carAd != null)
                          IconButton(
                            icon: const CustomIcon(
                              icon: AppIcons.menuDot,
                              size: StyleConsts.iconSize,
                            ),
                            onPressed: state.onMenuTap,
                          )
                        else
                          const IconButton(
                            onPressed: null,
                            icon: Icon(
                              Icons.clear,
                              color: Colors.transparent,
                            ),
                          )
                      ],
                    ),
                  ),
                ),
          Expanded(
            child: BlocListener<DeleteAdBloc, DeleteAdState>(
              listener: state.deleteAdHandler,
              child: BlocConsumer<MyAdsBloc, MyAdsState>(
                listener: state.myAdsStateHandler,
                builder: (context, myAdsState) {
                  if (myAdsState is MyAdsLoading) {
                    return const CustomLoadingWidget(pop: true);
                  } else if (myAdsState is MyAdsLoaded) {
                    return BlocConsumer<GetSwapRequestsBloc,
                        GetSwapRequestsState>(
                      listener: state.swapRequestsHandler,
                      builder: (context, srState) {
                        if (srState is GetSwapRequestsLoading) {
                          return const CustomLoadingWidget(pop: true);
                        } else {
                          return BlocConsumer<SwapLiveBloc, SwapLiveState>(
                            listener: state.swapLiveHandler,
                            builder: (context, slState) {
                              if (slState is SwapLiveLoading) {
                                return const CustomLoadingWidget(pop: true);
                              } else {
                                return myAdsState.myAdsList.isNotEmpty
                                    ? CustomRefreshableList(
                                        onRefresh: state.onRefresh,
                                        children: [
                                          AdCarCards(
                                            carAd: myAdsState.myAdsList.first,
                                            infoTag: TagModel(
                                              tagTitle: CarAdTagWidget(
                                                title: AppUtil.getBadgeTitle(
                                                  state.locale!,
                                                  myAdsState
                                                      .myAdsList.first.status!,
                                                ),
                                                color: AppUtil.getAdStateColor(
                                                  myAdsState
                                                      .myAdsList.first.status!,
                                                ),
                                              ),
                                              infoTitle: state.locale!.swappy,
                                              infoDetail: myAdsState
                                                  .myAdsList.first.adminMessage,
                                            ),
                                            controller: state.controller!,
                                            swiperController:
                                                state.swiperController,
                                            onCarImageTap: (index) => state
                                                .swiperController!
                                                .move(index),
                                          )
                                        ],
                                      )
                                    : BlocListener<StartAdBloc, StartAdState>(
                                        listener: state.startAdHandler,
                                        child: RefreshableErrorWidget(
                                          onRefresh: state.onRefresh,
                                          errorWidget: CustomErrorWidget(
                                            title: state.locale!.noAdsFound,
                                            message:
                                                state.locale!.noAdsFoundDetail,
                                            firstButtonTitle:
                                                state.locale!.placeAnAdd,
                                            svgImage:
                                                AppImages.vectorNoAdsFound,
                                            svgWidth: 220,
                                            svgHeight: 145,
                                            firstOnTap: state.startAdTap,
                                          ),
                                        ),
                                      );
                              }
                            },
                          );
                        }
                      },
                    );
                  } else if (myAdsState is MyAdsError) {
                    return HttpErrorWidget(
                      failure: myAdsState.failure,
                      onRetry: state.myAdsRetry,
                    );
                  } else {
                    return CustomErrorWidget(
                      title: state.locale!.noAdsFound,
                      message: state.locale!.noAdsFoundDetail,
                      firstButtonTitle: state.locale!.tryAgain,
                      svgImage: AppImages.vectorNoAdsFound,
                      svgWidth: 220,
                      svgHeight: 145,
                      firstOnTap: state.myAdsRetry,
                    );
                  }
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}
