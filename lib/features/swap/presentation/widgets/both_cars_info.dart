import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../domain/entities/swap_request.dart';

class BothCarsInfo extends StatelessWidget {
  const BothCarsInfo({
    Key? key,
    required this.isMe,
    required this.request,
  }) : super(key: key);

  final bool isMe;
  final SwapRequest? request;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
        top: StyleConsts.padding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                isMe
                    ? '${request!.receiverSwapAdReq!.car!.brandName} ${request!.receiverSwapAdReq!.car!.model}'
                    : '${request!.senderSwapAdReq!.car!.brandName} ${request!.senderSwapAdReq!.car!.model}',
                style: TextStyles.textMediumBold,
              ),
              if (isMe)
                if (request!.receiverSwapAdReq!.carClass != null)
                  Row(
                    children: [
                      Text(
                        '${locale!.className} ',
                        style: TextStyles.textMedium,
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
                            (request!.receiverSwapAdReq!.carClass!.className ??
                                    '-')
                                .replaceAll("Class ", ""),
                            style: TextStyles.textSmallBold
                                .copyWith(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
              if (!isMe)
                if (request!.senderSwapAdReq!.carClass != null)
                  Row(
                    children: [
                      Text(
                        '${locale!.className} ',
                        style: TextStyles.textSmall,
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
                            (request!.senderSwapAdReq!.carClass!.className ??
                                    '-')
                                .replaceAll("Class ", ""),
                            style: TextStyles.textSmallBold
                                .copyWith(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
            ],
          ),
          Container(
            margin: const EdgeInsetsDirectional.only(top: 6),
            child: Text(
              isMe
                  ? '${locale!.withYour} ${request!.senderSwapAdReq!.car!.brandName} ${request!.senderSwapAdReq!.car!.model}'
                  : '${locale!.withYour} ${request!.receiverSwapAdReq!.car!.brandName} ${request!.receiverSwapAdReq!.car!.model}',
              style: TextStyles.textSmall.copyWith(
                color: AppColors.textSubtitleColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
