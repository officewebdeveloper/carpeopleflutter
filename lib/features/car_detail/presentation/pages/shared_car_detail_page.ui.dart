import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../home/presentation/bloc/car_ad_bloc.dart';
import '../bloc/ad_prices_and_comments_bloc.dart';
import '../widgets/available_dates_card.dart';
import '../widgets/car_conditions_card.dart';
import '../widgets/car_detail_card.dart';
import '../widgets/car_detail_headers.dart';
import '../widgets/car_insurance_detail_card.dart';
import '../widgets/contact_detail_card.dart';
import '../widgets/detail_card_widget.dart';
import '../widgets/images_card.dart';
import '../widgets/more_detail_card.dart';
import '../widgets/no_swap_button_widget.dart';
import '../widgets/return_conditions_card.dart';
import '../widgets/swap_detail_card.dart';
import '../widgets/video_card.dart';
import 'shared_car_detail_page.dart';

class SharedCarDetailPageView
    extends WidgetView<SharedCarDetailPage, SharedCarDetailPageController> {
  const SharedCarDetailPageView(SharedCarDetailPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: state.onBackPressed,
      child: AdaptiveScaffold(
        appBar: null,
        cupertinoNavBar: null,
        body: SafeArea(
          child: BlocConsumer<CarAdBloc, CarAdState>(
            listener: state.carAdStateHandler,
            builder: (context, carAdState) {
              if (carAdState is CarAdLoaded) {
                state.updateCarAd(carAdState.carAd);
                return Column(
                  children: [
                    if (kIsIOS)
                      CarDetailIOSNavigationBar(
                        carAd: state.carAd,
                        infoTag: null,
                        bookmarkAdStateHandler: state.bookmarkAdStateHandler,
                        showBookmark: true,
                      )
                    else
                      SizedBox(
                        height: kToolbarHeight,
                        child: CarDetailAndroidAppBar(
                          carAd: state.carAd,
                          infoTag: null,
                          controller: controller,
                          bookmarkAdStateHandler: state.bookmarkAdStateHandler,
                          showBookmark: true,
                        ),
                      ),
                    Expanded(
                      child: state.carAd!.user!.id ==
                              state.controller!.getUserId
                          ? ListView(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: Column(
                                    children: <Widget>[
                                      if (state.carAd!.adFiles!.isNotEmpty)
                                        ImagesCard(
                                          carAd: state.carAd,
                                          swiperController:
                                              state.swiperController,
                                          infoTag: null,
                                          onCarImageTap: state.onCarImageTap,
                                        ),
                                      DetailCardWidget(
                                        controller: state.controller,
                                        carAd: state.carAd,
                                        myCars: const [],
                                        onSwapTap: state.onSwapTap,
                                      ),
                                      if (state.carAd!.video != null)
                                        VideoCard(carAd: state.carAd),
                                      if (state.carAd!.fromToDates!.isNotEmpty)
                                        AvailableDatesCard(carAd: state.carAd),
                                      CarDetailCard(carAd: state.carAd),
                                      ContactDetailCard(
                                        controller: state.controller,
                                        carAd: state.carAd,
                                      ),
                                      SwapDetailCard(carAd: state.carAd),
                                      if (state.carAd!.carCondition != null)
                                        CarConditionsCard(
                                          carAd: state.carAd,
                                          controller: state.controller,
                                        ),
                                      CarInsuranceDetailCard(
                                          carAd: state.carAd),
                                      ReturnConditionsCard(carAd: state.carAd),
                                      if (state.carAd!.details != null &&
                                          state.carAd!.details!.isNotEmpty)
                                        MoreDetailCard(carAd: state.carAd),
                                      //OtherOptionsCard(carAd: state.carAd),
                                    ],
                                  ),
                                ),
                              ],
                            )
                          : BlocBuilder<AdPricesAndCommentsBloc,
                              AdPricesAndCommentsState>(
                              builder: (context, adState) {
                                if (adState is AdPricesLoading) {
                                  return const CustomLoadingWidget(pop: true);
                                } else if (adState
                                    is AdPricesAndCommentsLoaded) {
                                  state.updateMyCars(adState.adPrices);
                                  return ListView(
                                    children: [
                                      SizedBox(
                                        width: double.infinity,
                                        child: Column(
                                          children: <Widget>[
                                            if (state
                                                .carAd!.adFiles!.isNotEmpty)
                                              ImagesCard(
                                                carAd: state.carAd,
                                                swiperController:
                                                    state.swiperController,
                                                infoTag: null,
                                                onCarImageTap:
                                                    state.onCarImageTap,
                                              ),
                                            DetailCardWidget(
                                              controller: state.controller,
                                              carAd: state.carAd,
                                              myCars: state.myCars,
                                              onSwapTap: state.onSwapTap,
                                            ),
                                            if (state.carAd!.video != null)
                                              VideoCard(carAd: state.carAd),
                                            if (state
                                                .carAd!.fromToDates!.isNotEmpty)
                                              AvailableDatesCard(
                                                  carAd: state.carAd),
                                            CarDetailCard(carAd: state.carAd),
                                            ContactDetailCard(
                                              controller: state.controller,
                                              carAd: state.carAd,
                                            ),
                                            SwapDetailCard(carAd: state.carAd),
                                            if (state.carAd!.carCondition !=
                                                null)
                                              CarConditionsCard(
                                                carAd: state.carAd,
                                                controller: state.controller,
                                              ),
                                            CarInsuranceDetailCard(
                                              carAd: state.carAd,
                                            ),
                                            ReturnConditionsCard(
                                                carAd: state.carAd),
                                            if (state.carAd!.details != null &&
                                                state
                                                    .carAd!.details!.isNotEmpty)
                                              MoreDetailCard(
                                                  carAd: state.carAd),
                                            // OtherOptionsCard(
                                            //     carAd: state.carAd),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                } else if (adState is AdPricesError) {
                                  return HttpErrorWidget(
                                    failure: adState.failure,
                                    onRetry: () => state.onPricesRetry(
                                      carAdState.carAd.id!,
                                      carAdState.carAd.user!.id!,
                                    ),
                                  );
                                } else {
                                  return const Offstage();
                                }
                              },
                            ),
                    ),
                    _Footer(
                      carAd: state.carAd,
                      controller: state.controller,
                      onSwapTap: state.onSwapTap,
                    ),
                  ],
                );
              } else if (carAdState is CarAdError) {
                return HttpErrorWidget(
                  failure: carAdState.failure,
                  onRetry: state.onRetry,
                );
              } else if (carAdState is CarAdLoading) {
                return const CustomLoadingWidget(pop: true);
              } else {
                return CustomErrorWidget(
                  title: state.locale!.adNotFound,
                  message: state.locale!.requestedAdNotAvailable,
                  firstButtonTitle: state.locale!.tryAgain,
                  svgImage: AppImages.vectorNoAdsFound,
                  svgWidth: 220,
                  svgHeight: 145,
                  firstOnTap: state.onRetry,
                );
              }
            },
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({
    Key? key,
    required this.carAd,
    required this.controller,
    required this.onSwapTap,
  }) : super(key: key);

  final CarAd? carAd;
  final GetStorageController? controller;
  final VoidCallback onSwapTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    if (carAd!.showSwapBtn != null && carAd!.showSwapBtn!) {
      if (carAd!.user!.id != controller!.getUserId &&
          carAd!.price! > 0 &&
          !carAd!.isHibernate! &&
          controller!.getDefaultCarStatus == 1) {
        return Container(
          height: 68,
          width: double.maxFinite,
          decoration: StyleConsts.footerDecoration,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              CustomButton(
                onTap: onSwapTap,
                title: locale!.swap,
                width: double.infinity,
                height: 48,
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            ],
          ),
        );
      } else {
        return const Offstage();
      }
    } else {
      return const NoSwapButtonWidget();
    }
  }
}
