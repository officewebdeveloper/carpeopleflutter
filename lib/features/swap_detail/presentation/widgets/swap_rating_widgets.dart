import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/util/swap_util.dart';
import '../bloc/rates_bloc.dart';
import 'swap_rating_card.dart';

class SwapRatingWidgets extends StatefulWidget {
  const SwapRatingWidgets({
    Key? key,
    required this.isMe,
    required this.request,
    required this.locale,
    required this.showRateButton,
  }) : super(key: key);

  final bool isMe;
  final SwapRequest? request;
  final AppLocalizations? locale;
  final Function(bool showButton) showRateButton;

  @override
  State<SwapRatingWidgets> createState() => _SwapRatingWidgetsState();
}

class _SwapRatingWidgetsState extends State<SwapRatingWidgets> {
  RatesBloc? ratesBloc;
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      ratesBloc = BlocProvider.of<RatesBloc>(context, listen: false);
      ratesBloc!.add(RatesEvent.getRates(controller.getUserId));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RatesBloc, RatesState>(
      listener: (context, state) => state.whenOrNull(
        loaded: (comments) {
          if (!SwapUtil.isRated(widget.request?.id ?? "", comments)) {
            widget.showRateButton(true);
          }
          return null;
        },
      ),
      builder: (context, state) {
        return state.maybeWhen(
          loading: () => Container(
            margin: const EdgeInsetsDirectional.only(top: StyleConsts.margin),
            width: double.infinity,
            child: const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.accentColor,
                ),
              ),
            ),
          ),
          loaded: (comments) {
            if (SwapUtil.isRated(widget.request?.id ?? "", comments)) {
              return Column(
                children: <Widget>[
                  SwapRatingCard(
                    title: widget.locale!.swapperWasRated,
                    rate: SwapUtil.getRate(widget.request?.id ?? "", comments)!
                            .score ??
                        0,
                  ),
                ],
              );
            } else {
              return const Offstage();
            }
          },
          error: (failure) => const Offstage(),
          orElse: () => const Offstage(),
        );
      },
    );
  }
}
