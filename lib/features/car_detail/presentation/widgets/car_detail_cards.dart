import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../my_ads/data/models/tag_model.dart';
import '../../../my_ads/presentation/bloc/delete_ad_bloc.dart';
import '../../../profile/presentation/widgets/view_user_comments_card.dart';
import '../bloc/ad_prices_and_comments_bloc.dart';
import 'available_dates_card.dart';
import 'car_conditions_card.dart';
import 'car_detail_card.dart';
import 'car_detail_footer.dart';
import 'car_insurance_detail_card.dart';
import 'contact_detail_card.dart';
import 'detail_card_widget.dart';
import 'images_card.dart';
import 'more_detail_card.dart';
import 'return_conditions_card.dart';
import 'swap_detail_card.dart';
import 'system_message_card.dart';
import 'video_card.dart';

class CarDetailCards extends StatelessWidget {
  const CarDetailCards({
    Key? key,
    required this.carAd,
    required this.infoTag,
    required this.controller,
    required this.swiperController,
    required this.isFromReceivedPage,
    required this.onCarImageTap,
    required this.onSwapTap,
    required this.deleteAdStateHandler,
    this.isRefreshable = false,
  }) : super(key: key);

  final CarAd? carAd;
  final TagModel? infoTag;
  final GetStorageController controller;
  final SwiperController? swiperController;
  final bool? isFromReceivedPage;
  final Function(int index) onCarImageTap;
  final VoidCallback? onSwapTap;
  final Function(DeleteAdState state)? deleteAdStateHandler;
  final bool isRefreshable;

  @override
  Widget build(BuildContext context) {
    final bool showSystemMessage = infoTag != null &&
        infoTag!.infoDetail != null &&
        infoTag!.infoDetail!.isNotEmpty &&
        carAd!.status != 1 &&
        carAd!.status != 2;
    if (infoTag != null || carAd!.user!.id == controller.getUserId) {
      return Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: <Widget>[
                      if (carAd!.adFiles!.isNotEmpty)
                        ImagesCard(
                          carAd: carAd,
                          swiperController: swiperController,
                          infoTag: infoTag,
                          onCarImageTap: onCarImageTap,
                        ),
                      DetailCardWidget(
                        controller: controller,
                        carAd: carAd,
                        myCars: const [],
                        onSwapTap: onSwapTap,
                      ),
                      if (infoTag != null)
                        if (showSystemMessage)
                          SystemMessageCard(infoTag: infoTag),
                      if (carAd!.video != null) VideoCard(carAd: carAd),
                      if (carAd!.fromToDates != null &&
                          carAd!.fromToDates!.isNotEmpty)
                        AvailableDatesCard(carAd: carAd),
                      CarDetailCard(carAd: carAd),
                      if (infoTag == null)
                        ContactDetailCard(
                          controller: controller,
                          carAd: carAd,
                        ),
                      SwapDetailCard(carAd: carAd),
                      //_carDateIsFlexibleCard(),
                      if (carAd!.carCondition != null)
                        CarConditionsCard(
                          carAd: carAd,
                          controller: controller,
                        ),
                      CarInsuranceDetailCard(carAd: carAd),
                      if (carAd!.carWashed! || carAd!.fillThank!)
                        ReturnConditionsCard(carAd: carAd),
                      if (carAd!.details != null && carAd!.details!.isNotEmpty)
                        MoreDetailCard(carAd: carAd),
                      const SizedBox(height: StyleConsts.mediumMargin),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (onSwapTap != null && deleteAdStateHandler != null)
            CarDetailFooter(
              carAd: carAd,
              infoTag: infoTag,
              controller: controller,
              isFromReceivedPage: isFromReceivedPage,
              myCars: const [],
              onSwapTap: onSwapTap!,
              deleteAdStateHandler: deleteAdStateHandler!,
            ),
        ],
      );
    } else {
      return BlocBuilder<AdPricesAndCommentsBloc, AdPricesAndCommentsState>(
        builder: (context, state) {
          if (state is AdPricesLoading) {
            return const Column(
              children: <Widget>[
                Expanded(child: CustomLoadingWidget(pop: true)),
              ],
            );
          } else if (state is AdPricesAndCommentsLoaded) {
            return Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Column(
                          children: <Widget>[
                            if (carAd!.adFiles!.isNotEmpty)
                              ImagesCard(
                                carAd: carAd,
                                swiperController: swiperController,
                                infoTag: infoTag,
                                onCarImageTap: onCarImageTap,
                              ),
                            DetailCardWidget(
                              controller: controller,
                              carAd: carAd,
                              myCars: state.adPrices,
                              onSwapTap: onSwapTap,
                            ),
                            if (infoTag != null)
                              if (showSystemMessage)
                                SystemMessageCard(infoTag: infoTag),
                            if (carAd!.video != null) VideoCard(carAd: carAd),
                            if (carAd!.fromToDates != null &&
                                carAd!.fromToDates!.isNotEmpty)
                              AvailableDatesCard(carAd: carAd),
                            CarDetailCard(carAd: carAd),
                            ContactDetailCard(
                              controller: controller,
                              carAd: carAd,
                            ),
                            SwapDetailCard(carAd: carAd),
                            if (carAd!.carCondition != null)
                              CarConditionsCard(
                                carAd: carAd,
                                controller: controller,
                              ),
                            CarInsuranceDetailCard(carAd: carAd),
                            if (carAd!.carWashed! || carAd!.fillThank!)
                              ReturnConditionsCard(carAd: carAd),
                            if (carAd!.details != null &&
                                carAd!.details!.isNotEmpty)
                              MoreDetailCard(carAd: carAd),
                            ViewUserCommentsCard(
                              locale: AppLocalizations.of(context)!,
                              userId: carAd!.user!.id ?? "",
                              comments: state.comments,
                            ),
                            const SizedBox(height: StyleConsts.mediumMargin),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (onSwapTap != null && deleteAdStateHandler != null)
                  CarDetailFooter(
                    carAd: carAd,
                    infoTag: infoTag,
                    controller: controller,
                    isFromReceivedPage: isFromReceivedPage,
                    myCars: state.adPrices,
                    onSwapTap: onSwapTap!,
                    deleteAdStateHandler: deleteAdStateHandler!,
                  ),
              ],
            );
          } else if (state is AdPricesError) {
            return Column(
              children: [
                Expanded(
                  child: HttpErrorWidget(
                    failure: state.failure,
                    onRetry: () {
                      BlocProvider.of<AdPricesAndCommentsBloc>(
                        context,
                        listen: false,
                      ).add(
                        GetAdPricesAndCommentsEvent(
                          carAd!.id,
                          controller.getUserId,
                          carAd!.user!.id!,
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          } else {
            return const Offstage();
          }
        },
      );
    }
  }
}
