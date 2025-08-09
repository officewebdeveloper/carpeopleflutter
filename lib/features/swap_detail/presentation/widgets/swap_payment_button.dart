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

class SwapPaymentButton extends StatelessWidget {
  const SwapPaymentButton({
    Key? key,
    required SwapRequest? request,
    required bool isMe,
    required AppLocalizations? locale,
    required this.updateButtonStatus,
    this.paymentFromBottomSheet = false,
  })  : _request = request,
        _isMe = isMe,
        _locale = locale,
        super(key: key);

  final SwapRequest? _request;
  final bool _isMe;
  final AppLocalizations? _locale;
  final Function(bool status) updateButtonStatus;
  final bool paymentFromBottomSheet;
  @override
  Widget build(BuildContext context) {
    if (!SwapUtil.isSwapEnded(_request!) &&
        TimeUtil.fullDateHours(DateTime.now().subtract(const Duration(days: 1)))
            .isBefore(_request!.fromToDates!.first.from!)) {
      if (!SwapUtil.isFree(_request!)) {
        if (SwapUtil.isSenderPay(_isMe, _request) ||
            SwapUtil.isReceiverPay(_isMe, _request)) {
          return CustomButton(
            onTap: () => onPayTap(context),
            title:
                '${_locale!.pay} ${_locale!.currency} ${addSpaces(SwapUtil.getPaymentAmount(_isMe, _request))}',
            width: double.infinity,
            color: AppColors.greenColor,
            margin: const EdgeInsetsDirectional.only(
              bottom: StyleConsts.padding,
              start: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
            ),
          );
        } else {
          updateButtonStatus(false);
          return const Offstage();
        }
      } else {
        if ((SwapUtil.isSenderPayComm(_isMe, _request) ||
            SwapUtil.isReceiverPayComm(_isMe, _request))) {
          return CustomButton(
            onTap: () => onPayCommission(context),
            title:
                '${_locale!.pay} ${_locale!.currency} ${addSpaces(_request!.totalCommission)}',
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
          updateButtonStatus(false);
          return const Offstage();
        }
      }
    } else {
      updateButtonStatus(false);
      return const Offstage();
    }
  }

  void onPayCommission(BuildContext context) {
    try {
      if (paymentFromBottomSheet) {
        Navigator.pop(context);
      }
      if (SwapUtil.isSenderPayComm(_isMe, _request)) {
        Navigator.of(context).pushNamed(PaymentPage.routeName, arguments: {
          "swapId": _request!.id,
          "swapCost": 0,
          "insuranceAndService": _request!.totalCommission,
          "extendId": "",
          "kind": PaymentType.swap,
        }).then((value) {
          if (!paymentFromBottomSheet) {
            BlocProvider.of<SwapBloc>(context).add(GetSwapEvent(_request!.id));
          }
        });
      } else if (SwapUtil.isReceiverPayComm(_isMe, _request)) {
        Navigator.of(context).pushNamed(PaymentPage.routeName, arguments: {
          "swapId": _request!.id,
          "swapCost": 0,
          "insuranceAndService": _request!.totalCommission,
          "extendId": "",
          "kind": PaymentType.swap,
        }).then((value) {
          if (!paymentFromBottomSheet) {
            BlocProvider.of<SwapBloc>(context).add(GetSwapEvent(_request!.id));
          }
        });
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void onPayTap(BuildContext context) {
    try {
      if (paymentFromBottomSheet) {
        Navigator.pop(context);
      }
      if (SwapUtil.isSenderPay(_isMe, _request)) {
        Navigator.of(context).pushNamed(PaymentPage.routeName, arguments: {
          "swapId": _request!.id,
          "swapCost": SwapUtil.myProfit(_isMe, _request)
              ? 0
              : _request!.totalReceiverIncome!.abs(),
          "insuranceAndService": _request!.totalCommission,
          "extendId": "",
          "kind": PaymentType.swap,
        }).then((value) {
          if (!paymentFromBottomSheet) {
            BlocProvider.of<SwapBloc>(context).add(GetSwapEvent(_request!.id));
          }
        });
      } else if (SwapUtil.isReceiverPay(_isMe, _request)) {
        Navigator.of(context).pushNamed(PaymentPage.routeName, arguments: {
          "swapId": _request!.id,
          "swapCost": SwapUtil.myProfit(_isMe, _request)
              ? 0
              : _request!.totalSenderIncome!.abs(),
          "insuranceAndService": _request!.totalCommission,
          "extendId": "",
          "kind": PaymentType.swap,
        }).then((value) {
          if (!paymentFromBottomSheet) {
            BlocProvider.of<SwapBloc>(context).add(GetSwapEvent(_request!.id));
          }
        });
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
