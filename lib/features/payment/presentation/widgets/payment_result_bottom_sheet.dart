import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/payment_result.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/bottom_sheet_handle.dart';
import '../../../../core/widgets/custom_button.dart';

class PaymentResultBottomSheet extends StatelessWidget {
  final PaymentResult paymentResult;

  const PaymentResultBottomSheet({
    Key? key,
    required this.paymentResult,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;

    bool isSuccessful =
        paymentResult == PaymentResult.successful ? true : false;

    return WillPopScope(
      onWillPop: AppUtil.onBottomSheetBackPressed,
      child: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(StyleConsts.bottomSheetRadius),
            topRight: Radius.circular(StyleConsts.bottomSheetRadius),
          ),
          color: Colors.white,
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const BottomSheetHandle(),
              const SizedBox(height: 36),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Container(
                    alignment: Alignment.center,
                    child: SvgPicture.asset(
                      isSuccessful
                          ? AppImages.vectorSuccessfulPayment
                          : AppImages.vectorUnSuccessfulPayment,
                      width: 140,
                      height: 140,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    width: 250,
                    alignment: Alignment.center,
                    margin: const EdgeInsetsDirectional.only(
                      bottom: StyleConsts.padding,
                    ),
                    child: Text(
                      isSuccessful
                          ? locale.paymentWasSuccessful
                          : locale.unsuccessfulPayment,
                      style: TextStyles.textMediumBold.copyWith(
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Container(
                    width: 250,
                    alignment: Alignment.center,
                    child: Text(
                      isSuccessful
                          ? locale.thankYouForYourPayment
                          : locale.unsuccessfulPaymentDetail,
                      style: TextStyles.textMedium.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 28),
                  CustomButton(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    title: locale.close,
                    width: double.infinity,
                    margin: const EdgeInsetsDirectional.only(
                      bottom: StyleConsts.padding,
                      start: StyleConsts.padding,
                      end: StyleConsts.padding,
                    ),
                    color: AppColors.lightButtonBG,
                    textColor: AppColors.textSubtitleColor,
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
