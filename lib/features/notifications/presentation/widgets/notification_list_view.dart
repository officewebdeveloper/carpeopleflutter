import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_refreshable_list_builder.dart';
import '../../../../core/widgets/pagination_loading.dart';
import '../../domain/entities/app_notification.dart';
import '../bloc/notifications_bloc.dart';
import 'notification_item.dart';

class NotificationListView extends StatelessWidget {
  const NotificationListView({
    Key? key,
    required this.scrollController,
    required this.updateStatus,
    required this.onRefresh,
    required this.onNotificationTap,
  }) : super(key: key);

  final ScrollController scrollController;
  final Function(AppNotification notification) updateStatus;
  final Future<void> Function() onRefresh;
  final Function(AppNotification notification) onNotificationTap;

  @override
  Widget build(BuildContext context) {
    final notifsBloc = BlocProvider.of<NotificationsBloc>(
      context,
      listen: false,
    );
    return CustomRefreshableListBuilder(
      onRefresh: onRefresh,
      controller: scrollController,
      padding: const EdgeInsetsDirectional.only(
        top: StyleConsts.margin,
        bottom: 20,
      ),
      itemCount: notifsBloc.hasMore
          ? notifsBloc.notifications.length + 1
          : notifsBloc.notifications.length,
      builder: (context, index) {
        if (index >= notifsBloc.notifications.length) {
          return const PaginationLoading();
        } else {
          updateStatus(notifsBloc.notifications[index]);
          return NotificationItem(
            title: notifsBloc.notifications[index].title,
            description: notifsBloc.notifications[index].body,
            time: notifsBloc.notifications[index].created!,
            image: notifsBloc.notifications[index].senderUser != null
                ? notifsBloc
                    .notifications[index].senderUser!.profileImageAddress
                : null,
            isNew: notifsBloc.notifications[index].status == 0,
            isSystemMessage: notifsBloc.notifications[index].senderUser == null,
            user: notifsBloc.notifications[index].senderUser,
            onTap: () => onNotificationTap(notifsBloc.notifications[index]),
          );
        }
      },
    );
  }
}
