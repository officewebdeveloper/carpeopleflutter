import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../home/domain/entities/car_ad.dart';

class MoreDetailCard extends StatefulWidget {
  const MoreDetailCard({
    Key? key,
    required this.carAd,
  }) : super(key: key);

  final CarAd? carAd;

  @override
  State<MoreDetailCard> createState() => _MoreDetailCardState();
}

class _MoreDetailCardState extends State<MoreDetailCard> {
  bool showMore = false;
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
      padding: EdgeInsetsDirectional.only(
        bottom:
            widget.carAd!.details != null && widget.carAd!.details!.length > 60
                ? 0
                : StyleConsts.mediumMargin,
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
                      locale.moreDetail,
                      style: TextStyles.textMediumBold,
                    ),
                  ],
                ),
                const CustomDivider(
                  verticalMargin: VerticalMargin.symmetric(
                    margin: StyleConsts.padding,
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.mediumMargin,
                    end: StyleConsts.mediumMargin,
                  ),
                  child: Text(
                    widget.carAd!.details != null
                        ? showMore
                            ? widget.carAd!.details!
                            : widget.carAd!.details!.length > 61
                                ? "${widget.carAd!.details!.substring(0, 60)}..."
                                : widget.carAd!.details!
                        : 'N/A',
                    style: TextStyles.textSmall
                        .copyWith(color: AppColors.textSubtitleColor),
                  ),
                ),
                if (widget.carAd!.details != null &&
                    widget.carAd!.details!.length > 60)
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          showMore = !showMore;
                        });
                      },
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(StyleConsts.borderRadius),
                        bottomRight: Radius.circular(StyleConsts.borderRadius),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(StyleConsts.margin),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            if (showMore)
                              Icon(
                                MdiIcons.chevronUp,
                                color: AppColors.textSubtitleColor,
                              )
                            else
                              Icon(
                                MdiIcons.chevronDown,
                                color: AppColors.textSubtitleColor,
                              ),
                            Text(
                              showMore ? locale.showLess : locale.showMore,
                              style: TextStyles.textSmall.copyWith(
                                color: AppColors.textSubtitleColor,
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
