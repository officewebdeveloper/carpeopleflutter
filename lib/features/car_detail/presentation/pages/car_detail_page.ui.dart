import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../home/presentation/bloc/car_ad_bloc.dart';
import '../widgets/car_detail_cards.dart';
import '../widgets/car_detail_headers.dart';
import 'car_detail_page.dart';

class CarDetailPageView
    extends WidgetView<CarDetailPage, CarDetailPageController> {
  const CarDetailPageView(CarDetailPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: CarDetailAndroidAppBar(
        carAd: state.carAd,
        infoTag: state.infoTag,
        bookmarkAdStateHandler: state.bookmarkAdStateHandler,
        controller: controller,
        showBookmark: state.showBookmark,
      ),
      cupertinoNavBar: CarDetailIOSNavigationBar(
        carAd: state.carAd,
        infoTag: state.infoTag,
        bookmarkAdStateHandler: state.bookmarkAdStateHandler,
        showBookmark: state.showBookmark,
      ),
      body: SafeArea(
        child: BlocConsumer<CarAdBloc, CarAdState>(
          listener: state.carAdStateHandler,
          builder: (context, carAdState) {
            if (carAdState is CarAdLoading) {
              return const Column(
                children: <Widget>[
                  Expanded(
                    child: CustomLoadingWidget(pop: true),
                  ),
                ],
              );
            } else if (carAdState is CarAdLoaded) {
              return CarDetailCards(
                carAd: state.carAd,
                infoTag: state.infoTag,
                controller: state.controller,
                swiperController: state.swiperController,
                isFromReceivedPage: state.isFromReceivedPage,
                onCarImageTap: state.onCarImageTap,
                onSwapTap: state.onSwapTap,
                deleteAdStateHandler: state.deleteAdHandler,
              );
            } else if (carAdState is CarAdError) {
              return HttpErrorWidget(
                failure: carAdState.failure,
                onRetry: () {
                  context.read<CarAdBloc>().add(
                        GetCarAdEvent(
                          state.carAd!.id,
                          state.controller.getDefaultCarId,
                          controller.getUserId,
                        ),
                      );
                },
              );
            } else {
              return const Offstage();
            }
          },
        ),
      ),
    );
  }
}
