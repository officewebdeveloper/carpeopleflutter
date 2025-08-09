import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/car_detail_util.dart';
import '../../../../core/util/currency_format.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../home/domain/entities/car_ad.dart';

class CarDetailCard extends StatefulWidget {
  const CarDetailCard({
    Key? key,
    required this.carAd,
  }) : super(key: key);

  final CarAd? carAd;

  @override
  State<CarDetailCard> createState() => _CarDetailCardState();
}

class _CarDetailCardState extends State<CarDetailCard> {
  bool showMoreDetail = false;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.margin,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      width: double.infinity,
      height: showMoreDetail ? 406 : 336,
      padding: const EdgeInsetsDirectional.only(
        bottom: 0,
      ),
      decoration: StyleConsts.universalDecoration,
      child: Column(
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.mediumMargin,
            ),
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: <Widget>[
                    const SizedBox(width: StyleConsts.mediumMargin),
                    Text(
                      locale.details,
                      textAlign: TextAlign.justify,
                      style: TextStyles.textMediumBold,
                    ),
                  ],
                ),
                const CustomDivider(
                  verticalMargin: VerticalMargin(top: StyleConsts.padding),
                ),
                _DetailItem(
                  locale.category,
                  widget.carAd!.carClass != null
                      ? (widget.carAd!.carClass!.className ?? "-")
                          .replaceAll("Class ", "")
                      : "-",
                  showCat: true,
                ),
                _DetailItem(
                  locale.year,
                  widget.carAd!.year != null
                      ? widget.carAd!.year.toString()
                      : 'N/A',
                  isDark: true,
                ),
                _DetailItem(
                  locale.kilometers,
                  widget.carAd!.kilometer != null
                      ? widget.carAd!.kilometer == 300001
                          ? "300 000+"
                          : addSpaces(widget.carAd!.kilometer)
                      : "N/A",
                ),
                _DetailItem(
                  locale.interiorColor,
                  widget.carAd!.interiorColor != null
                      ? CarDetailUtil.getCarColorString(
                          locale,
                          widget.carAd!.interiorColor!,
                        )
                      : 'N/A',
                  isDark: true,
                ),
                _DetailItem(
                  locale.color,
                  widget.carAd!.color != null
                      ? CarDetailUtil.getCarColorString(
                          locale,
                          widget.carAd!.color!,
                        )
                      : 'N/A',
                ),
                _DetailItem(
                  locale.seats,
                  widget.carAd!.seats != null
                      ? widget.carAd!.seats != 9
                          ? widget.carAd!.seats.toString()
                          : '+9'
                      : 'N/A',
                  isDark: true,
                ),
                _DetailItem(
                  locale.type,
                  widget.carAd!.car!.type != null
                      ? CarDetailUtil.getCarTypeString(
                          locale, widget.carAd!.car!.type!)
                      : 'N/A',
                ),
                if (showMoreDetail) ...[
                  _DetailItem(
                    locale.cylinders,
                    widget.carAd!.car!.cylinders != null
                        ? CarDetailUtil.getCarCylindersString(
                            locale,
                            widget.carAd!.car!.cylinders!,
                          )
                        : 'N/A',
                    isDark: true,
                  ),
                  _DetailItem(
                    locale.fuel,
                    widget.carAd!.car!.fuel != null
                        ? CarDetailUtil.getCarFuelString(
                            locale, widget.carAd!.car!.fuel!)
                        : 'N/A',
                  ),
                ],
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        showMoreDetail = !showMoreDetail;
                      });
                    },
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(StyleConsts.borderRadius),
                      bottomRight: Radius.circular(StyleConsts.borderRadius),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          if (showMoreDetail)
                            Icon(
                              MdiIcons.chevronUp,
                              color: AppColors.textTitleColor,
                            )
                          else
                            Icon(
                              MdiIcons.chevronDown,
                              color: AppColors.textTitleColor,
                            ),
                          Text(
                            showMoreDetail ? locale.showLess : locale.showMore,
                            style: TextStyles.textSmall.copyWith(
                              color: AppColors.textTitleColor,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  const _DetailItem(
    this.title,
    this.detail, {
    Key? key,
    this.isDark = false,
    this.showCat = false,
  }) : super(key: key);

  final String title;
  final String detail;
  final bool isDark;
  final bool showCat;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: isDark
          ? StyleConsts.boxBorder2.copyWith(color: AppColors.greyItemBackground)
          : null,
      height: 32,
      margin: const EdgeInsetsDirectional.only(
        top: 2.5,
      ),
      child: Row(
        children: <Widget>[
          const SizedBox(width: StyleConsts.mediumMargin),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  title,
                  style: TextStyles.textSmall.copyWith(
                    color: AppColors.textSubtitleColor,
                  ),
                ),
                if (!showCat)
                  Text(
                    detail,
                    style: TextStyles.textSmallBold,
                  ),
                if (showCat)
                  Row(
                    children: [
                      Text(
                        '${AppLocalizations.of(context)!.className} ',
                        style: TextStyles.textSmallBold,
                      ),
                      Container(
                        width: 19,
                        height: 19,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.accentColor,
                        ),
                        child: Center(
                          child: Text(
                            detail,
                            style: TextStyles.textSmallBold.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(width: StyleConsts.mediumMargin),
        ],
      ),
    );
  }
}
