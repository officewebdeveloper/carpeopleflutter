import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:swappy/core/util/app_util.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../my_ads/data/models/tag_model.dart';
import '../pages/car_detail_page.dart';
import 'main_car_image.dart';

class ImagesCard extends StatelessWidget {
  const ImagesCard({
    Key? key,
    required this.carAd,
    required this.swiperController,
    required this.infoTag,
    required this.onCarImageTap,
  }) : super(key: key);

  final CarAd? carAd;
  final SwiperController? swiperController;
  final TagModel? infoTag;
  final Function(int index) onCarImageTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.only(
        top: StyleConsts.margin,
      ),
      child: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                MainCarImage(
                  adFiles: carAd!.adFiles,
                  swiperController: swiperController,
                  infoTag: infoTag,
                  isHibernate: carAd!.isHibernate,
                ),
                const SizedBox(height: StyleConsts.margin),
                SizedBox(
                  height: 50,
                  child: _CarImagesRow(
                    adFiles: carAd!.adFiles,
                    onCarImageTap: onCarImageTap,
                  ),
                ),
                const SizedBox(height: StyleConsts.margin),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _CarImagesRow extends StatelessWidget {
  const _CarImagesRow({
    Key? key,
    required this.adFiles,
    required this.onCarImageTap,
  }) : super(key: key);

  final List<AdFile>? adFiles;
  final Function(int index) onCarImageTap;

  @override
  Widget build(BuildContext context) {
    List<AdFile> carImages =
        adFiles!.where((file) => file.kind != 14 && file.kind != 15).toList();
    List<String?> carImageList = carImages
        .map(
          (file) => AppUtil.resizeCarImage(
            context,
            file.imageUrl ?? "",
          ),
        )
        .toList();

    return ScrollConfiguration(
      behavior: MyBehavior(),
      child: ListView.builder(
        padding: const EdgeInsetsDirectional.only(
          start: StyleConsts.margin,
          end: StyleConsts.margin,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: carImageList.length,
        itemBuilder: (context, index) => _CarImageItem(
          index: index,
          image: carImageList[index],
          onCarImageTap: onCarImageTap,
        ),
      ),
    );
  }
}

class _CarImageItem extends StatelessWidget {
  const _CarImageItem({
    Key? key,
    required this.index,
    required this.image,
    required this.onCarImageTap,
  }) : super(key: key);

  final int index;
  final String? image;
  final Function(int index) onCarImageTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onCarImageTap(index),
      child: Container(
        margin: EdgeInsetsDirectional.only(
          start: index == 0 ? 0 : StyleConsts.margin,
        ),
        decoration: StyleConsts.universalDecoration,
        height: 50,
        width: 76,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
          child: CustomImage(
            imageUrl: image!,
            placeHolder: Image.asset(
              AppImages.mainPlaceholder,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
