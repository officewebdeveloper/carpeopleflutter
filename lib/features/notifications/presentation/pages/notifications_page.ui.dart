import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/refreshable_error_widget.dart';
import '../../../../core/widgets/widget_view.dart';
import '../bloc/notifications_bloc.dart';
import '../widgets/notification_list_view.dart';
import 'notifications_page.dart';

class NotificationsPageView
    extends WidgetView<NotificationsPage, NotificationsPageController> {
  const NotificationsPageView(NotificationsPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.title!,
        actions: const [],
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.title!,
        trailing: const Offstage(),
        heroTag: "NotificationsPage",
      ),
      backgroundColor: AppColors.primaryBackground,
      body: Column(
        children: <Widget>[
          Expanded(child: BlocBuilder<NotificationsBloc, NotificationsState>(
            builder: (context, nState) {
              if (nState is NotificationsLoading) {
                return const CustomLoadingWidget(pop: true);
              } else if (nState is NotificationsLoaded ||
                  nState is NotificationsNextLoading) {
                return state.notificationsBloc.notifications.isNotEmpty
                    ? NotificationListView(
                        scrollController: state.scrollController,
                        updateStatus: state.updateStatus,
                        onRefresh: state.onRefresh,
                        onNotificationTap: state.onNotificationTap,
                      )
                    : RefreshableErrorWidget(
                        errorWidget: CustomErrorWidget(
                          svgImage: AppImages.vectorNoNotifications,
                          svgWidth: 220,
                          svgHeight: 220,
                          title:
                              AppLocalizations.of(context)!.noNewNotifications,
                          message: "",
                        ),
                        onRefresh: state.onRefresh,
                      );
              } else if (nState is NotificationsError) {
                return HttpErrorWidget(
                  failure: nState.failure,
                  onRetry: () {
                    state.notificationsBloc.add(
                      GetNotificationsEvent(
                        state.controller.getUserId,
                      ),
                    );
                  },
                );
              } else {
                return const Offstage();
              }
            },
          ))
        ],
      ),
    );
  }
}
