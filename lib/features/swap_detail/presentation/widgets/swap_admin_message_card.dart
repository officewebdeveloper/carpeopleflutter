import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/swap_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../swap/domain/entities/swap_request.dart';

class SwapAdminMessageCard extends StatelessWidget {
  const SwapAdminMessageCard(
    this.message, {
    Key? key,
    required this.request,
    this.isInfo,
  }) : super(key: key);

  final String message;
  final bool? isInfo;
  final SwapRequest? request;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        top: StyleConsts.padding,
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      width: double.infinity,
      child: Card(
        color: request!.swapStatus != SwapStatus.complete
            ? Colors.white
            : AppColors.greenColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
          side: const BorderSide(
            color: Color(0xffE4E2E2),
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(StyleConsts.mediumMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                AppLocalizations.of(context)!.swappy,
                style: TextStyles.textSmallBold.copyWith(
                  color: request!.swapStatus == SwapStatus.complete
                      ? Colors.white
                      : isInfo!
                          ? AppColors.textSubtitleColor
                          : Colors.white,
                ),
              ),
              Container(
                margin: const EdgeInsetsDirectional.only(top: 6),
                child: Text(
                  message,
                  style: TextStyles.textSmall.copyWith(
                    color: request!.swapStatus == SwapStatus.complete
                        ? Colors.white
                        : isInfo!
                            ? AppColors.textSubtitleColor
                            : Colors.white,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
