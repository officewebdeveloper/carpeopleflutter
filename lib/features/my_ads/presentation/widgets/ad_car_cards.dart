import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:swappy/core/styles/style_consts.dart';
import 'package:swappy/core/util/get_storage_controller.dart';
import 'package:swappy/features/car_detail/presentation/widgets/available_dates_card.dart';
import 'package:swappy/features/car_detail/presentation/widgets/car_conditions_card.dart';
import 'package:swappy/features/car_detail/presentation/widgets/car_detail_card.dart';
import 'package:swappy/features/car_detail/presentation/widgets/car_insurance_detail_card.dart';
import 'package:swappy/features/car_detail/presentation/widgets/contact_detail_card.dart';
import 'package:swappy/features/car_detail/presentation/widgets/detail_card_widget.dart';
import 'package:swappy/features/car_detail/presentation/widgets/images_card.dart';
import 'package:swappy/features/car_detail/presentation/widgets/more_detail_card.dart';
import 'package:swappy/features/car_detail/presentation/widgets/return_conditions_card.dart';
import 'package:swappy/features/car_detail/presentation/widgets/swap_detail_card.dart';
import 'package:swappy/features/car_detail/presentation/widgets/system_message_card.dart';
import 'package:swappy/features/car_detail/presentation/widgets/video_card.dart';
import 'package:swappy/features/home/domain/entities/car_ad.dart';
import 'package:swappy/features/my_ads/data/models/tag_model.dart';

class AdCarCards extends StatelessWidget {
  final CarAd? carAd;
  final TagModel? infoTag;
  final GetStorageController controller;
  final SwiperController? swiperController;
  final Function(int index) onCarImageTap;
  const AdCarCards({
    Key? key,
    required this.carAd,
    required this.infoTag,
    required this.controller,
    required this.swiperController,
    required this.onCarImageTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool showSystemMessage = infoTag != null &&
        infoTag!.infoDetail != null &&
        infoTag!.infoDetail!.isNotEmpty &&
        carAd!.status != 1 &&
        carAd!.status != 2;
    return SizedBox(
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
            onSwapTap: null,
          ),
          if (infoTag != null)
            if (showSystemMessage) SystemMessageCard(infoTag: infoTag),
          if (carAd!.video != null) VideoCard(carAd: carAd),
          if (carAd!.fromToDates!.isNotEmpty) AvailableDatesCard(carAd: carAd),
          CarDetailCard(carAd: carAd),
          if (infoTag == null)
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
          if (carAd!.details != null && carAd!.details!.isNotEmpty)
            MoreDetailCard(carAd: carAd),
          const SizedBox(height: StyleConsts.mediumMargin),
        ],
      ),
    );
  }
}
