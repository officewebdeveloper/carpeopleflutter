import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:universal_platform/universal_platform.dart';
// ignore: depend_on_referenced_packages
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_bottom_sheet.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_row.dart';

class CancelSwapBottomSheet extends StatelessWidget {
  const CancelSwapBottomSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return CustomBottomSheet(
      children: [
        Row(
          children: [
            const SizedBox(width: StyleConsts.mediumMargin),
            Text(
              locale.cancelSwap,
              style: TextStyles.textTitleMediumBold,
            ),
          ],
        ),
        const SizedBox(height: StyleConsts.textMargin),
        CustomRow(
          horizontalMargin: const HorizontalMargin.symmetric(
            margin: StyleConsts.mediumMargin,
          ),
          child: Text(
            locale.cancelSwapDetail,
            style: TextStyles.textMedium.copyWith(
              color: AppColors.textSubtitleColor,
            ),
            textAlign: TextAlign.start,
          ),
        ),
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(margin: StyleConsts.padding),
        ),
        CustomRow(
          horizontalMargin: const HorizontalMargin.symmetric(
            margin: StyleConsts.mediumMargin,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    locale.operatorNumber,
                    style: TextStyles.textMediumBold,
                  ),
                  const SizedBox(height: StyleConsts.textMargin),
                  Text(
                    AppConsts.supportPhoneFormatted,
                    style: TextStyles.textSmall.copyWith(
                      color: AppColors.textSubtitleColor,
                    ),
                  )
                ],
              ),
              GestureDetector(
                onTap: () {
                  try {
                    if (UniversalPlatform.isIOS) {
                      _launchURL(
                          'tel:${AppUtil.iosFormattedNumber(AppConsts.supportPhone)}');
                    } else if (UniversalPlatform.isAndroid) {
                      _launchURL('tel:${AppConsts.supportPhone}');
                    } else {
                      FlutterClipboard.copy(AppConsts.supportPhone)
                          .then((value) {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${AppConsts.supportPhone} Copied to Clipboard',
                              style: TextStyles.textSmall
                                  .copyWith(color: Colors.white),
                            ),
                          ),
                        );
                      });
                    }
                  } catch (e, s) {
                    AppUtil.captureException(e, stackTrace: s);
                  }
                },
                child: Container(
                  width: 74,
                  height: 34,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.0),
                    color: AppColors.greenColor.withOpacity(0.08),
                  ),
                  child: Align(
                    child: Text(
                      locale.call,
                      style: TextStyles.textMediumBold.copyWith(
                        color: AppColors.greenColor,
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(margin: StyleConsts.padding),
        ),
        CustomButton(
          onTap: () {
            try {
              Navigator.of(context).pop();
            } catch (e, s) {
              AppUtil.captureException(e, stackTrace: s);
            }
          },
          title: locale.cancel,
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: StyleConsts.padding),
        ),
        const SizedBox(height: StyleConsts.padding),
      ],
    );
  }

  void _launchURL(String url) async => await canLaunchUrl(Uri.parse(url))
      ? await launchUrl(Uri.parse(url))
      : throw 'Could not launch $url';
}
