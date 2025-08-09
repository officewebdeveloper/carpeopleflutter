import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../bloc/rates_bloc.dart';
import '../bloc/swap_bloc.dart';
import 'rating_bottom_sheet.dart';

class SwapRateButton extends StatelessWidget {
  const SwapRateButton({
    Key? key,
    required SwapRequest? request,
    required bool isMe,
    required AppLocalizations? locale,
  })  : _request = request,
        _isMe = isMe,
        _locale = locale,
        super(key: key);

  final SwapRequest? _request;
  final bool _isMe;
  final AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(
            margin: StyleConsts.padding,
          ),
        ),
        CustomButton(
          onTap: () => onRateTap(context),
          title: _locale!.rateThisSwap,
          width: double.infinity,
          height: StyleConsts.buttonHeight,
          margin: const EdgeInsetsDirectional.only(
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
        ),
      ],
    );
  }

  void onRateTap(BuildContext context) {
    showMaterialModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => RatingBottomSheet(
        request: _request,
        isMe: _isMe,
        index: 0,
      ),
    ).then((value) {
      BlocProvider.of<SwapBloc>(context, listen: false).add(
        GetSwapEvent(
          _request!.id,
        ),
      );
      BlocProvider.of<RatesBloc>(context, listen: false).add(
        RatesEvent.getRates(
          controller.getUserId,
        ),
      );
    });
  }
}
