import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/currency_format.dart';
import '../../domain/entities/swap_request.dart';

class RequetCommissionRow extends StatelessWidget {
  const RequetCommissionRow({
    Key? key,
    required AppLocalizations? locale,
    required this.request,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final SwapRequest? request;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
      ),
      child: Row(
        children: <Widget>[
          SizedBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _locale!.swappyCommission,
                  style: TextStyles.textMediumBold,
                ),
                const SizedBox(height: StyleConsts.textMargin),
                Text(
                  request!.totalCommission == 0
                      ? _locale!.free
                      : '${_locale!.currency} ${addSpaces(request!.totalCommission)}',
                  style: TextStyles.textSmall.copyWith(
                    color: AppColors.textSubtitleColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
