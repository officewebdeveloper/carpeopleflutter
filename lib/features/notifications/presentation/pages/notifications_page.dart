import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/enums/extend_status.dart';
import '../../../../core/enums/swap_status.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/notification_handler.dart';
import '../../../my_ads/presentation/bloc/my_ads_bloc.dart';
import '../../../my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../../nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../../../nav_manager/presentation/cubit/notification_cubit.dart';
import '../../../support/presentation/pages/support_page.dart';
import '../../domain/entities/app_notification.dart';
import '../bloc/notifications_bloc.dart';
import 'notifications_page.ui.dart';
import 'swap_live_review_page.dart';
import 'swap_request_review_page.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({Key? key}) : super(key: key);

  @override
  State<NotificationsPage> createState() => NotificationsPageController();
}

class NotificationsPageController extends State<NotificationsPage> {
  late GetStorageController controller;
  late NotificationsBloc notificationsBloc;
  late NotificationHandler notificationHandler;
  String? title;
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void _initComponent() {
    notificationHandler = NotificationHandler();
    controller = Get.put(GetStorageController());
    scrollController = ScrollController();
    scrollController.addListener(_onScroll);
    if (kIsIOS) {
      FlutterAppBadger.removeBadge();
    }
  }

  @override
  Widget build(BuildContext context) {
    notificationsBloc = BlocProvider.of<NotificationsBloc>(
      context,
      listen: false,
    );

    notificationsBloc.add(GetNotificationsEvent(
      controller.getUserId,
    ));

    BlocProvider.of<NotificationsCubit>(
      context,
      listen: false,
    ).setStatus(false);

    title = AppLocalizations.of(context)!.notificationsTitle;

    return NotificationsPageView(this);
  }

  void onNotificationTap(AppNotification notif) {
    try {
      if (notif.notifPageId != null) {
        if (notif.notifPage == NotifPage.homePage) {
          context.read<NavManagerCubit>().changePage(0);
          return;
        }

        if (notif.notifPage == NotifPage.myAds) {
          context.read<NavManagerCubit>().changePage(1);
          return;
        }

        if (notif.notifPage == NotifPage.request ||
            notif.notifPage == NotifPage.swapRequest) {
          if (notif.relationId != null && notif.relationId!.isNotEmpty) {
            Navigator.pushNamed(
              context,
              SwapRequestReviewPage.routeName,
              arguments: notif.relationId,
            );
          } else {
            context.read<NavManagerCubit>().changePage(
                  2,
                );
          }
          return;
        }

        if (notif.notifPage == NotifPage.swapping) {
          if (notif.relationId != null && notif.relationId!.isNotEmpty) {
            Navigator.pushNamed(
              context,
              SwapLiveReviewPage.routeName,
              arguments: notif.relationId,
            );
          } else {
            context.read<NavManagerCubit>().changePage(
                  2,
                );
          }
          return;
        }

        if (notif.notifPage == NotifPage.ticketHistory) {
          Navigator.pushNamed(
            context,
            SupportPage.routeName,
          );
          return;
        }
      } else {
        if (notif.ad == null &&
            notif.admin == null &&
            notif.swap == null &&
            notif.ticket == null) {
          context.read<NavManagerCubit>().changePage(0);
          return;
        }

        if (notif.ticket != null) {
          Navigator.pushNamed(
            context,
            SupportPage.routeName,
          );
        }

        if (notif.ad != null) {
          context.read<NavManagerCubit>().changePage(1);
          context.read<MyAdsListBloc>().add(
                GetMyAdsListEvent(controller.getUserId),
              );
          context.read<MyAdsBloc>().add(
                GetMyAdsEvent(controller.getUserId),
              );
        }
        if (notif.senderUser != null && notif.swap != null) {
          if (notif.swap!.swapStatus == SwapStatus.newSwap ||
              (notif.swap!.swapExtendTime != null &&
                  notif.swap!.swapExtendTime!.isNotEmpty &&
                  notif.swap!.swapExtendTime!.first.status ==
                      ExtendStatus.isNew.index) ||
              (notif.swap!.swapLocationRes != null &&
                  notif.swap!.swapLocationRes!.isNotEmpty &&
                  notif.swap!.swapLocationRes!.first.status == 0)) {
            Navigator.pushNamed(
              context,
              SwapRequestReviewPage.routeName,
              arguments: notif.swap!,
            );
          } else {
            Navigator.pushNamed(
              context,
              SwapLiveReviewPage.routeName,
              arguments: notif.swap!,
            );
          }
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  Future<void> onRefresh() async {
    notificationsBloc.add(GetNotificationsEvent(
      controller.getUserId,
    ));
  }

  updateStatus(AppNotification notification) {
    if (notification.status == 0) {
      notificationHandler.setSeenNotification(
        notification.id,
      );
    }
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController) &&
        notificationsBloc.hasMore) {
      notificationsBloc.add(GetNextNotificationsEvent(
        controller.getUserId,
      ));
    }
  }
}
