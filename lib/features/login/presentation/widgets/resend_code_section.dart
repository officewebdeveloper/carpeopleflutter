import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_countdown_timer/index.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../cubit/is_send_again_active_cubit.dart';
import '../cubit/login_validation_code_timer_cubit.dart';

class ResendCodeSection extends StatelessWidget {
  const ResendCodeSection({
    Key? key,
    required this.status,
    required this.endTime,
    required this.timerController,
    required this.onResendTap,
    required this.onEnd,
  }) : super(key: key);

  final String? status;
  final CountdownTimerController? timerController;
  final int endTime;
  final Function(bool state) onResendTap;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Column(
      children: <Widget>[
        const SizedBox(height: 24),
        Text(
          locale.didntReceiveCode,
          style: TextStyles.textSmall.copyWith(
            color: AppColors.textSubtitleColor,
          ),
        ),
        BlocBuilder<IsSendAgainActiveCubit, bool>(
          builder: (context, state) {
            return GestureDetector(
              onTap: () => onResendTap(state),
              child: Container(
                margin: const EdgeInsetsDirectional.only(top: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      status == locale.sendAgain
                          ? locale.sendAgain
                          : locale.sent,
                      style: TextStyles.textSmall.copyWith(
                        color: state
                            ? AppColors.accentColor
                            : AppColors.textSubtitleColor,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsetsDirectional.only(start: 2),
                      child: BlocBuilder<LoginValidationCodeTimerCubit, bool>(
                        builder: (context, state) {
                          return CountdownTimer(
                            endTime: endTime,
                            controller: timerController,
                            endWidget: Container(),
                            onEnd: onEnd,
                            textStyle: TextStyles.textMediumBold,
                            widgetBuilder: (context, time) {
                              if (time == null) {
                                return Container();
                              } else {
                                return Text(
                                  '(0${time.min ?? 0}:${time.sec! < 10 ? '0' : ''}${time.sec})',
                                  style: TextStyles.textSmall.copyWith(
                                    color: AppColors.textSubtitleColor,
                                  ),
                                );
                              }
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
