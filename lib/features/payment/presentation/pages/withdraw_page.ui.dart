import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../../injectable.dart';
import '../../../profile/presentation/bloc/get_user_info_bloc.dart';
import '../bloc/withdraw_operation_bloc.dart';
import '../bloc/withdraws_bloc.dart';
import '../widgets/withdraw_history_widget.dart';
import '../widgets/withdraw_request_widget.dart';
import '../widgets/withdraw_tab_bar.dart';
import 'withdraw_page.dart';

class WithdrawPageView
    extends WidgetView<WithdrawPage, WithdrawPageController> {
  const WithdrawPageView(WithdrawPageController states, {Key? key})
      : super(states, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.withdraw,
        leading: CustomBackButton(context),
        hasDivider: false,
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.withdraw,
        leading: CustomBackButton(context),
        hasDivider: false,
      ),
      body: Column(
        children: <Widget>[
          WithdrawTabBar(
            tabController: state.tabController,
            locale: state.locale!,
          ),
          Expanded(
            child: BlocBuilder<GetUserInfoBloc, GetUserInfoState>(
              builder: (context, userState) {
                if (userState is GetUserInfoLoading) {
                  return const CustomLoadingWidget(pop: true);
                } else if (userState is GetUserInfoLoaded) {
                  return BlocBuilder<WithdrawsBloc, WithdrawsState>(
                    builder: (context, wbState) {
                      if (wbState is WithdrawsLoading) {
                        return TabBarView(
                          controller: state.tabController,
                          children: const [
                            CustomLoadingWidget(pop: true),
                            CustomLoadingWidget(pop: true),
                          ],
                        );
                      } else if (wbState is WithdrawsLoaded ||
                          wbState is WithdrawsNextLoading) {
                        return TabBarView(
                          controller: state.tabController,
                          children: [
                            BlocProvider<WithdrawOperationBloc>(
                              create: (context) =>
                                  getIt.get<WithdrawOperationBloc>(),
                              child: WithdrawRequestWidget(
                                withdraws: state.withdrawsBloc.withdraws,
                                user: userState.user,
                              ),
                            ),
                            WithdrawHistoryWidget(
                              userId: state.controller.getUserId,
                              tabController: state.tabController,
                              scrollController: state.scrollController,
                            ),
                          ],
                        );
                      } else if (wbState is WithdrawsError) {
                        return TabBarView(
                          controller: state.tabController,
                          children: [
                            HttpErrorWidget(
                              failure: wbState.failure,
                              onRetry: state.onRetry,
                            ),
                            HttpErrorWidget(
                              failure: wbState.failure,
                              onRetry: state.onRetry,
                            ),
                          ],
                        );
                      } else {
                        return TabBarView(
                          controller: state.tabController,
                          children: const [
                            Offstage(),
                            Offstage(),
                          ],
                        );
                      }
                    },
                  );
                } else if (userState is GetUserInfoError) {
                  return HttpErrorWidget(
                    failure: userState.failure,
                    onRetry: state.onRetry,
                  );
                } else {
                  return const Offstage();
                }
              },
            ),
          )
        ],
      ),
    );
  }
}
