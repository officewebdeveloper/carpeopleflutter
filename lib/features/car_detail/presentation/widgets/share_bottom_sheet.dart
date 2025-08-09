import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../home/domain/entities/car_ad.dart';

class ShareBottomSheet extends StatelessWidget {
  const ShareBottomSheet({
    Key? key,
    required this.carAd,
  }) : super(key: key);

  final CarAd carAd;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: StyleConsts.margin,
              ),
              width: double.maxFinite,
              height: StyleConsts.buttonHeight,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(StyleConsts.borderRadius)),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                  onTap: () => onShareTap(locale),
                  child: Container(
                    width: double.infinity,
                    height: StyleConsts.buttonHeight,
                    alignment: Alignment.center,
                    child: Text(
                      locale.share,
                      style: TextStyles.textMedium,
                    ),
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsetsDirectional.all(StyleConsts.margin),
              width: double.maxFinite,
              height: StyleConsts.buttonHeight,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(StyleConsts.borderRadius)),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    width: double.infinity,
                    height: StyleConsts.buttonHeight,
                    alignment: Alignment.center,
                    child: Text(
                      locale.cancel,
                      style: TextStyles.textMedium.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<void> onShareTap(AppLocalizations locale) async {
    final String shareText =
        '${locale.checkOutThisCarFrom} ${locale.swappy} ${AppConsts.shareBaseUrl}?${carAd.id}';
    final String shareSubject =
        "${locale.swappy} - ${carAd.car!.brandName} ${carAd.car!.model}";
    try {
      if (kIsIOS) {
        Share.share(
          shareText,
          subject: shareSubject,
        );
      } else {
        Share.share(
          shareText,
          subject: shareSubject,
        );
      }
    } catch (e) {
      FlutterClipboard.copy(shareText).then((value) {
        AppUtil.showToast(locale.carLinkCopiedToKeyboard);
      });
    }
  }
}
