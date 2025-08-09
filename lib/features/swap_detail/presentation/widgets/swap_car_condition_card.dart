import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../car_detail/presentation/pages/car_condition_page.dart';
import '../../../swap/domain/entities/swap_request.dart';

class SwapCarConditionCard extends StatelessWidget {
  const SwapCarConditionCard({
    Key? key,
    required bool isMe,
    required SwapRequest? request,
    required AppLocalizations? locale,
  })  : _isMe = isMe,
        _request = request,
        _locale = locale,
        super(key: key);

  final bool _isMe;
  final SwapRequest? _request;
  final AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    if (_isMe) {
      if (_request!.receiverSwapAdReq!.carCondition != null) {
        return CarConditionCard(
          isMe: _isMe,
          request: _request,
          locale: _locale,
        );
      } else {
        return const Offstage();
      }
    } else {
      if (_request!.senderSwapAdReq!.carCondition != null) {
        return CarConditionCard(
          isMe: _isMe,
          request: _request,
          locale: _locale,
        );
      } else {
        return const Offstage();
      }
    }
  }
}

class CarConditionCard extends StatelessWidget {
  const CarConditionCard({
    Key? key,
    required bool isMe,
    required SwapRequest? request,
    required AppLocalizations? locale,
  })  : _isMe = isMe,
        _request = request,
        _locale = locale,
        super(key: key);

  final bool _isMe;
  final SwapRequest? _request;
  final AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        Navigator.of(context).pushNamed(
          CarConditionPage.routeName,
          arguments:
              _isMe ? _request!.receiverSwapAdReq : _request!.senderSwapAdReq,
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
        child: CustomCard(
          decoration: StyleConsts.universalDecoration,
          children: [
            Row(
              children: <Widget>[
                const SizedBox(width: StyleConsts.mediumMargin),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        _locale!.hostCarCondition,
                        style: TextStyles.textMediumBold,
                      ),
                      const CustomIcon(
                        icon: AppIcons.arrowRight,
                        size: 16,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: StyleConsts.mediumMargin),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
