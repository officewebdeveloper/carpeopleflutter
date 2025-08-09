import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:swappy/core/util/app_util.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../my_ads/data/models/tag_model.dart';
import '../../../my_ads/presentation/widgets/car_ad_tag_widget.dart';
import '../pages/car_photos_page.dart';

class MainCarImage extends StatelessWidget {
  const MainCarImage({
    Key? key,
    required this.adFiles,
    required this.swiperController,
    required this.infoTag,
    required this.isHibernate,
  }) : super(key: key);

  final List<AdFile>? adFiles;
  final SwiperController? swiperController;
  final TagModel? infoTag;
  final bool? isHibernate;

  @override
  Widget build(BuildContext context) {
    List<AdFile> carImages =
        adFiles!.where((file) => file.kind != 14 && file.kind != 15).toList();
    List<String?> carImageList = carImages
        .map(
          (file) => AppUtil.resizeCarImage(context, file.imageUrl ?? ""),
        )
        .toList();

    return carImageList.isEmpty
        ? const Offstage()
        : Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: (MediaQuery.of(context).size.width -
                            (StyleConsts.margin + 2)) /
                        1.78,
                    margin: const EdgeInsetsDirectional.only(
                      start: StyleConsts.margin,
                      end: StyleConsts.margin,
                    ),
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(StyleConsts.borderRadius),
                      color: const Color(0x05000000),
                      boxShadow: const [
                        BoxShadow(
                          offset: Offset(0, 2),
                          blurRadius: 4,
                          spreadRadius: 0,
                          color: Color(0x11000000),
                        )
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(StyleConsts.borderRadius),
                      child: Swiper(
                        controller: swiperController,
                        itemCount: carImageList.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.of(context).pushNamed(
                                CarPhotosPage.routeName,
                                arguments: {
                                  'index': index,
                                  'carPhotos': carImageList,
                                },
                              );
                            },
                            child: CustomImage(
                              imageUrl: carImageList[index]!,
                              placeHolder: Image.asset(
                                AppImages.mainPlaceholder,
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
              if (infoTag != null)
                Align(
                  alignment: Alignment.topLeft,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Column(
                        children: [
                          if (isHibernate == null ||
                              (isHibernate != null && !isHibernate!))
                            Container(
                              margin: const EdgeInsetsDirectional.only(
                                top: StyleConsts.mediumMargin,
                                start: StyleConsts.mediumMargin,
                              ),
                              child: infoTag!.tagTitle,
                            ),
                          if (isHibernate != null && isHibernate!)
                            Container(
                              margin: const EdgeInsetsDirectional.only(
                                top: StyleConsts.mediumMargin,
                                start: StyleConsts.mediumMargin,
                              ),
                              child: CarAdTagWidget(
                                title:
                                    AppLocalizations.of(context)!.deactivated,
                                color: AppColors.orangeColor,
                              ),
                            )
                        ],
                      ),
                    ],
                  ),
                ),
            ],
          );
  }
}
