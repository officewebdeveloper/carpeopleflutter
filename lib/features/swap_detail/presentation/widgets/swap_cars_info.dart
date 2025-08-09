import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../car_detail/presentation/pages/car_detail_page.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../my_ads/data/models/tag_model.dart';
import '../../../my_ads/presentation/widgets/car_ad_tag_widget.dart';
import '../../../swap/domain/entities/swap_request.dart';

class SwapCarsInfoWidget extends StatelessWidget {
  const SwapCarsInfoWidget({
    Key? key,
    required AppLocalizations? locale,
    required SwapRequest? request,
    required bool isMe,
  })  : _locale = locale,
        _request = request,
        _isMe = isMe,
        super(key: key);

  final AppLocalizations? _locale;
  final SwapRequest? _request;
  final bool _isMe;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
      child: CustomCard(
        topMargin: StyleConsts.margin,
        bottomPadding: StyleConsts.mediumMargin,
        topPadding: StyleConsts.mediumMargin,
        width: double.infinity,
        decoration: StyleConsts.universalDecoration,
        children: [
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
            ),
            child: Text(
              _locale!.cars,
              style: TextStyles.textTitleMediumBold,
            ),
          ),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          CarsInfoWidget(request: _request!, isMe: _isMe),
        ],
      ),
    );
  }
}

class CarsInfoWidget extends StatelessWidget {
  const CarsInfoWidget({
    Key? key,
    required this.request,
    required this.isMe,
  }) : super(key: key);

  final SwapRequest request;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            CarAd carAd =
                isMe ? request.senderSwapAdReq! : request.receiverSwapAdReq!;
            Navigator.of(context).pushNamed(
              CarDetailPage.routeName,
              arguments: [
                carAd,
                TagModel(
                  tagTitle: CarAdTagWidget(
                    title: AppUtil.getBadgeTitle(
                      AppLocalizations.of(context)!,
                      carAd.status!,
                    ),
                    color: AppUtil.getAdStateColor(
                      carAd.status!,
                    ),
                  ),
                  infoTitle: AppLocalizations.of(context)!.swappy,
                  infoDetail: carAd.adminMessage,
                  showFooter: false,
                ),
                null,
              ],
            );
          },
          child: Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 82,
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(StyleConsts.borderRadius),
                  ),
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.circular(StyleConsts.borderRadius),
                    child: CustomImage(
                      imageUrl: AppUtil.resizeCarImage(
                        context,
                        isMe
                            ? request.senderSwapAdReq!.adFiles!.first.imageUrl!
                            : request
                                .receiverSwapAdReq!.adFiles!.first.imageUrl!,
                      ),
                      placeHolder: Image.asset(
                        AppImages.mainPlaceholder,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: StyleConsts.padding),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        AppLocalizations.of(context)!.myCar,
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: StyleConsts.textMargin),
                      Text(
                        isMe
                            ? '${request.senderSwapAdReq!.car!.brandName} ${request.senderSwapAdReq!.car!.model}'
                            : '${request.receiverSwapAdReq!.car!.brandName} ${request.receiverSwapAdReq!.car!.model}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        softWrap: true,
                        textWidthBasis: TextWidthBasis.parent,
                        style: TextStyles.textSmall.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            CarAd? carAd =
                isMe ? request.receiverSwapAdReq : request.senderSwapAdReq;
            Navigator.of(context).pushNamed(
              CarDetailPage.routeName,
              arguments: [
                carAd,
                null,
                null,
              ],
            );
          },
          child: Container(
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.padding,
              start: StyleConsts.mediumMargin,
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 82,
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(StyleConsts.borderRadius),
                  ),
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.circular(StyleConsts.borderRadius),
                    child: CustomImage(
                      imageUrl: AppUtil.resizeCarImage(
                        context,
                        isMe
                            ? request
                                .receiverSwapAdReq!.adFiles!.first.imageUrl!
                            : request.senderSwapAdReq!.adFiles!.first.imageUrl!,
                      ),
                      placeHolder: Image.asset(
                        AppImages.mainPlaceholder,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: StyleConsts.padding),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      AppLocalizations.of(context)!.hostCar,
                      style: TextStyles.textMediumBold,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: StyleConsts.textMargin),
                    Text(
                      isMe
                          ? '${request.receiverSwapAdReq!.car!.brandName} ${request.receiverSwapAdReq!.car!.model}'
                          : '${request.senderSwapAdReq!.car!.brandName} ${request.senderSwapAdReq!.car!.model}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      textWidthBasis: TextWidthBasis.parent,
                      style: TextStyles.textSmall.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
