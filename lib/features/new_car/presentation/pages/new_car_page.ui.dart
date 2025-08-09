import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/new_car_mode.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../home/data/models/car_ad_model.dart';
import '../../../home/presentation/bloc/car_ad_bloc.dart';
import '../cubit/new_car_step_cubit.dart';
import '../widgets/new_car_step_widget.dart';
import 'new_car_page.dart';

class NewCarPageView extends WidgetView<NewCarPage, NewCarPageController> {
  const NewCarPageView(NewCarPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: state.onBackPressed,
      child: AdaptiveScaffold(
        appBar: _AndroidAppBar(
          newCarMode: state.newCarMode,
          transaction: state.transaction,
        ),
        cupertinoNavBar: _IOSNavigationBar(
          newCarMode: state.newCarMode,
          transaction: state.transaction,
        ),
        body: SafeArea(
          child: BlocBuilder<NewCarStepCubit, int>(
            builder: (context, step) {
              return state.newCarMode == NewCarMode.add
                  ? NewCarStepWidget(
                      step: step,
                      newCarMode: state.newCarMode,
                      carAdModel: const CarAdModel(),
                      transaction: state.transaction,
                    )
                  : BlocConsumer<CarAdBloc, CarAdState>(
                      listener: state.carAdHandler,
                      builder: (context, caState) {
                        if (caState is CarAdLoaded) {
                          return NewCarStepWidget(
                            step: step,
                            newCarMode: state.newCarMode,
                            carAdModel: caState.carAd as CarAdModel,
                            transaction: state.transaction,
                          );
                        } else if (caState is CarAdError) {
                          return HttpErrorWidget(
                            failure: caState.failure,
                            onRetry: () {
                              if (state.newCarMode == NewCarMode.completeAd ||
                                  state.newCarMode == NewCarMode.editAd) {
                                state.carAdBloc!.add(
                                  GetCarAdEvent(
                                    state.controller!.getAdTrackId,
                                    null,
                                    state.controller!.getUserId,
                                  ),
                                );
                              }
                            },
                          );
                        } else {
                          return const CustomLoadingWidget(pop: true);
                        }
                      },
                    );
            },
          ),
        ),
      ),
    );
  }
}

class _IOSNavigationBar extends StatelessWidget
    implements ObstructingPreferredSizeWidget {
  const _IOSNavigationBar({
    Key? key,
    required this.newCarMode,
    required this.transaction,
  }) : super(key: key);

  final NewCarMode? newCarMode;
  final ISentrySpan transaction;

  @override
  Widget build(BuildContext context) {
    return CupertinoNavigationBar(
      backgroundColor: Colors.white,
      padding: EdgeInsetsDirectional.zero,
      border: const Border(
        bottom: BorderSide(
          width: 0,
          color: Colors.transparent,
        ),
      ),
      leading: CustomBackButton(context),
      middle: const _NewCarTitle(),
      trailing: BlocBuilder<NewCarStepCubit, int>(
        builder: (context, state) {
          return state != 1
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          transaction.status = const SpanStatus.aborted();
                          transaction.finish();
                          Navigator.pop(context);
                        },
                        child: Text(
                          AppLocalizations.of(context)!.cancel,
                          style: TextStyles.textSmall.copyWith(
                            color: AppColors.colorRed,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: StyleConsts.mediumMargin)
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: null,
                        child: Text(
                          AppLocalizations.of(context)!.cancel,
                          style: TextStyles.textSmall.copyWith(
                            color: Colors.transparent,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: StyleConsts.mediumMargin)
                  ],
                );
        },
      ),
    );
  }

  @override
  Size get preferredSize =>
      const Size.fromHeight(kMinInteractiveDimensionCupertino);

  @override
  bool shouldFullyObstruct(BuildContext context) {
    final Color backgroundColor =
        CupertinoDynamicColor.maybeResolve(Colors.white, context) ??
            CupertinoTheme.of(context).barBackgroundColor;
    return backgroundColor.alpha == 0xFF;
  }
}

class _AndroidAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _AndroidAppBar({
    Key? key,
    required this.newCarMode,
    required this.transaction,
  }) : super(key: key);

  final NewCarMode? newCarMode;
  final ISentrySpan transaction;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kToolbarHeight,
      child: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        elevation: StyleConsts.appBarElevation,
        shadowColor: Colors.transparent,
        leading: CustomBackButton(context),
        actions: [
          BlocBuilder<NewCarStepCubit, int>(
            builder: (context, state) {
              return context.read<NewCarStepCubit>().state != 1
                  ? Row(
                      children: [
                        Center(
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              transaction.status = const SpanStatus.aborted();
                              transaction.finish();
                              Navigator.pop(context);
                            },
                            child: Text(
                              AppLocalizations.of(context)!.cancel,
                              style: TextStyles.textSmall.copyWith(
                                color: AppColors.colorRed,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: StyleConsts.mediumMargin)
                      ],
                    )
                  : Row(
                      children: [
                        Center(
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: null,
                            child: Text(
                              AppLocalizations.of(context)!.cancel,
                              style: TextStyles.textSmall
                                  .copyWith(color: Colors.transparent),
                            ),
                          ),
                        ),
                        const SizedBox(width: StyleConsts.mediumMargin)
                      ],
                    );
            },
          )
        ],
        title: const _NewCarTitle(),
      ),
    );
  }

  @override
  Size get preferredSize => AppBar().preferredSize;
}

class _NewCarTitle extends StatelessWidget {
  const _NewCarTitle({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsetsDirectional.only(top: 5, start: 8),
        width: double.infinity,
        alignment: Alignment.center,
        child: Text(
          AppLocalizations.of(context)!.uploadMyCar,
          style: TextStyles.textExtraLargeBold.copyWith(fontSize: 18),
          textAlign: TextAlign.left,
        ),
      ),
    );
  }
}
