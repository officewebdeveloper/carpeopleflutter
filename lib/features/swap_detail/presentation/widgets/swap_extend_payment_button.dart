import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/payment_type.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/currency_format.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../payment/presentation/pages/payment_page.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/util/swap_util.dart';
import '../bloc/swap_bloc.dart';

class SwapExtendPaymentButton extends StatelessWidget {
  const SwapExtendPaymentButton({
    Key? key,
    required SwapRequest? request,
    required bool isMe,
    required AppLocalizations? locale,
    required this.updateShowStatus,
  })  : _request = request,
        _isMe = isMe,
        _locale = locale,
        super(key: key);

  final SwapRequest? _request;
  final bool _isMe;
  final AppLocalizations? _locale;
  final Function(bool status) updateShowStatus;

  @override
  Widget build(BuildContext context) {
    bool canPayForExtend = (SwapUtil.extendTimeIsAccepted(_request)) &&
        !TimeUtil.zeroDateHours(DateTime.now()).isAfter(TimeUtil.fullDateHours(
            _request!.swapExtendTime!.last.fromToDates!.to!));
    if (canPayForExtend) {
      if (!SwapUtil.isSwapEnded(_request!)) {
        if (!SwapUtil.isFree(_request!)) {
          if (SwapUtil.isExtendSenderPay(_isMe, _request) ||
              SwapUtil.isExtendReceiverPay(_isMe, _request)) {
            return CustomButton(
              onTap: () => extendPay(context),
              title:
                  '${_locale!.pay} ${_locale!.currency} ${addSpaces(SwapUtil.getPaymentAmountExtend(_isMe, _request))}',
              width: double.infinity,
              height: StyleConsts.buttonHeight,
              color: AppColors.greenColor,
              margin: const EdgeInsetsDirectional.only(
                bottom: StyleConsts.padding,
                start: StyleConsts.mediumMargin,
                end: StyleConsts.mediumMargin,
              ),
            );
          } else {
            updateShowStatus(false);
            return const Offstage();
          }
        } else {
          if ((SwapUtil.isExtendSenderPayComm(_isMe, _request!) ||
              SwapUtil.isExtendReceiverPayComm(_isMe, _request!))) {
            return CustomButton(
              onTap: () => extendPayCommission(context),
              title:
                  '${_locale!.pay} ${_locale!.currency} ${addSpaces(_request!.extendDaysTotalCommission)}',
              width: double.infinity,
              height: StyleConsts.buttonHeight,
              color: AppColors.greenColor,
              margin: const EdgeInsetsDirectional.only(
                bottom: StyleConsts.padding,
                start: StyleConsts.mediumMargin,
                end: StyleConsts.mediumMargin,
              ),
            );
          } else {
            updateShowStatus(false);
            return const Offstage();
          }
        }
      } else {
        updateShowStatus(false);
        return const Offstage();
      }
    } else {
      updateShowStatus(false);
      return const Offstage();
    }
  }

  void extendPayCommission(BuildContext context) {
    try {
      if (SwapUtil.isExtendSenderPayComm(_isMe, _request!)) {
        Navigator.of(context).pushNamed(PaymentPage.routeName, arguments: {
          "swapId": "",
          "swapCost": 0,
          "insuranceAndService": _request!.extendDaysTotalCommission,
          "extendId": _request!.swapExtendTime!.last.id,
          "kind": PaymentType.extendTime,
        }).then((value) {
          BlocProvider.of<SwapBloc>(context).add(GetSwapEvent(_request!.id));
        });
      } else if (SwapUtil.isExtendReceiverPayComm(_isMe, _request!)) {
        Navigator.of(context).pushNamed(PaymentPage.routeName, arguments: {
          "swapId": "",
          "swapCost": 0,
          "insuranceAndService": _request!.extendDaysTotalCommission,
          "extendId": _request!.swapExtendTime!.last.id,
          "kind": PaymentType.extendTime,
        }).then((value) {
          BlocProvider.of<SwapBloc>(context).add(GetSwapEvent(_request!.id));
        });
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void extendPay(BuildContext context) {
    try {
      if (SwapUtil.isExtendSenderPay(_isMe, _request)) {
        Navigator.of(context).pushNamed(PaymentPage.routeName, arguments: {
          "swapId": "",
          "swapCost": SwapUtil.myProfit(_isMe, _request)
              ? 0
              : (_request!.extendDays! * _request!.perDayReceiverIncome!.abs()),
          "insuranceAndService": _request!.extendDaysTotalCommission,
          "extendId": _request!.swapExtendTime!.last.id,
          "kind": PaymentType.extendTime,
        }).then((value) {
          BlocProvider.of<SwapBloc>(context).add(GetSwapEvent(_request!.id));
        });
      } else if (SwapUtil.isExtendReceiverPay(_isMe, _request)) {
        Navigator.of(context).pushNamed(PaymentPage.routeName, arguments: {
          "swapId": "",
          "swapCost": SwapUtil.myProfit(_isMe, _request)
              ? 0
              : (_request!.extendDays! * _request!.perDaySenderIncome!.abs()),
          "insuranceAndService": _request!.extendDaysTotalCommission,
          "extendId": _request!.swapExtendTime!.last.id,
          "kind": PaymentType.extendTime,
        }).then((value) {
          BlocProvider.of<SwapBloc>(context).add(GetSwapEvent(_request!.id));
        });
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
