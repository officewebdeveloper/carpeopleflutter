import 'dart:async';
import 'dart:convert';

import 'package:app_links/app_links.dart';
import 'package:feature_discovery/feature_discovery.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/nav_pages.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/handle_fcm_token.dart';
import '../../../../core/util/swap_live_util.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../car_detail/presentation/pages/shared_car_detail_page.dart';
import '../../../chat/data/models/chat_data_model.dart';
import '../../../chat/presentation/cubit/chatting_with_cubit.dart';
import '../../../chat/presentation/pages/chat_page.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../../my_ads/presentation/pages/my_ads_page.dart';
import '../../../notifications/presentation/pages/notifications_page.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../../../swap/presentation/pages/swap_page.dart';
import '../cubit/nav_manager_cubit.dart';
import '../cubit/notification_cubit.dart';

class NavManager extends StatefulWidget {
  static const String routeName = '/nav';

  const NavManager({Key? key}) : super(key: key);

  @override
  State<NavManager> createState() => _NavManagerState();
}

class _NavManagerState extends State<NavManager> {
  final appLinks = AppLinks();
  DateTime? currentBackPressTime;
  late GetStorageController _controller;
  late AndroidNotificationChannel channel;
  late HandleFcmToken _handleFcmToken;
  late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;

  late PageController pageController;
  late List<Widget> pages;
  late int selectedPageIndex;
  late ScrollController homeScrollController;

  @override
  void initState() {
    _initDiscovery();
    super.initState();
    _initComponent();
  }

  @override
  void didChangeDependencies() {
    precacheImage(const AssetImage(AppImages.mainPlaceholder), context);
    precacheImage(const AssetImage(AppImages.placeHolder), context);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    isMyAdsLoaded = false;
    initialAdsListLoad = true;
    return WillPopScope(
      onWillPop: onBackPressed,
      child: BlocListener<NavManagerCubit, NavManagerState>(
        listener: handleNavigationListener,
        child: Scaffold(
          body: PageView(
            controller: pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: pages,
          ),
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CustomDivider(),
              BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                currentIndex: selectedPageIndex,
                iconSize: 15,
                selectedFontSize: 8,
                unselectedFontSize: 8,
                selectedItemColor: AppColors.accentColor,
                unselectedItemColor: AppColors.buttonBarIconDeactiveColor,
                backgroundColor: Colors.white,
                elevation: 0,
                selectedLabelStyle: TextStyles.textExtraSmallBold.copyWith(
                  color: AppColors.accentColor,
                ),
                unselectedLabelStyle: TextStyles.textExtraSmallBold.copyWith(
                  color: AppColors.buttonBarDeactiveColor,
                ),
                items: _navButtons(context, selectedPageIndex),
                onTap: onNavItemTap,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void handleNavigationListener(BuildContext context, NavManagerState state) {
    if (state.indexValue != selectedPageIndex) {
      setState(() {
        selectedPageIndex = state.indexValue;
        pageController.jumpToPage(state.indexValue);
      });
    }
  }

  void onNavItemTap(int index) {
    setState(() {
      if (selectedPageIndex == 0 && index == 0) {
        homeScrollController.animateTo(
          0,
          duration: const Duration(milliseconds: AppConsts.animationDefault),
          curve: Curves.linear,
        );
      }
      selectedPageIndex = index;
      pageController.jumpToPage(index);
      context.read<NavManagerCubit>().changePage(index);
    });
  }

  void _initComponent() {
    selectedPageIndex = NavPage.home.index;
    homeScrollController = ScrollController();
    pages = [
      HomePage(scrollController: homeScrollController),
      const MyAdsPage(),
      const SwapPage(),
      const NotificationsPage(),
      const ProfilePage(),
    ];

    pageController = PageController(initialPage: selectedPageIndex);

    _controller = Get.put(GetStorageController());
    _handleFcmToken = HandleFcmToken(_controller.getUserId);
    _setupLocalNotifications();
    _handleNotificationOpens();
    _setupNotificatonListeners();
    _fcmTokenRefreshListener();

    Future.delayed(Duration.zero, () {
      checkDeepLink();
    });

    Future.delayed(const Duration(milliseconds: 50), () {
      SwapLiveUtil.showSwapInfoBottomSheet(context);
      SwapLiveUtil.showForceRateBottomSheet(context);
    });
  }

  void _initDiscovery() {
    // SchedulerBinding.instance.addPostFrameCallback((Duration duration) {
    //   Future.delayed(const Duration(seconds: 1), () {
    //     FeatureDiscovery.discoverFeatures(
    //       context,
    //       const <String>{
    //         'item_1',
    //         'item_0',
    //         'item_2',
    //         'item_4',
    //       },
    //     );
    //   });
    // });
  }

  List<BottomNavigationBarItem> _navButtons(BuildContext context, int index) {
    final locale = AppLocalizations.of(context)!;
    return [
      _navItem(
        index == 0,
        locale.navHomeTitle,
        AppIcons.home,
        0,
      ),
      _navItem(
        index == 1,
        locale.navMyAds,
        AppIcons.car,
        1,
      ),
      _navItem(
        index == 2,
        locale.navSwapTitle,
        AppImages.swapFilled2,
        2,
      ),
      _navItem(
        index == 3,
        locale.navNotificationTitle,
        AppIcons.notifications,
        3,
      ),
      _navItem(
        index == 4,
        locale.profileTitle,
        AppIcons.profile,
        4,
      ),
    ];
  }

  String _getTitle(int index) {
    final locale = AppLocalizations.of(context);
    switch (index) {
      case 0:
        return locale!.navHomeTitle;
      case 1:
        return locale!.navMyAds;
      case 2:
        return locale!.navSwapTitle;
      case 3:
        return locale!.navNotificationTitle;
      case 4:
        return locale!.profileTitle;
      default:
        return "";
    }
  }

  String _getGuideSubTitle(int index) {
    final locale = AppLocalizations.of(context);
    switch (index) {
      case 0:
        return locale!.guideHome;
      case 1:
        return locale!.guideMyCar;
      case 2:
        return locale!.guideSwap;
      case 3:
        return "";
      case 4:
        return locale!.guideProfile;
      default:
        return "";
    }
  }

  BottomNavigationBarItem _navItem(
    bool isSelected,
    String label,
    String iconString,
    int index,
  ) {
    return BottomNavigationBarItem(
      label: label,
      icon: DescribedFeatureOverlay(
        featureId: 'item_$index',
        backgroundDismissible: false,
        barrierDismissible: false,
        backgroundOpacity: 0.9,
        tapTarget: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 4),
              child: index == 2
                  ? _TapTargetSwapWidget(
                      iconString: iconString,
                      index: index,
                    )
                  : CustomIcon(
                      icon: iconString,
                      color: index == 2
                          ? AppColors.buttonBarIconDeactiveColor
                          : AppColors.accentColor,
                    ),
            ),
            Text(
              _getTitle(index),
              style: TextStyles.textExtraSmallBold.copyWith(
                color: AppColors.accentColor,
              ),
            )
          ],
        ), // The widget that will be displayed as the tap target.
        title: Text(
          _getTitle(index),
          style: TextStyles.textMediumBold.copyWith(color: Colors.white),
        ),
        description: Text(
          _getGuideSubTitle(index),
          style: TextStyles.textSmall.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColors.accentColor,
        targetColor: Colors.white,
        textColor: Colors.white,
        child: Stack(
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 4),
              child: index == 2
                  ? Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 0.2,
                            blurRadius: 0.2,
                            offset: const Offset(
                                0.2, 0.8), // changes position of shadow
                          ),
                        ],
                      ),
                      child: Image.asset(
                        iconString,
                        color: isSelected
                            ? index == 2
                                ? null
                                : AppColors.accentColor
                            : null,
                        width: 24,
                        height: 24,
                      ),
                    )
                  : CustomIcon(
                      icon: iconString,
                      color: isSelected
                          ? index == 2
                              ? AppColors.buttonBarIconDeactiveColor
                              : AppColors.accentColor
                          : AppColors.buttonBarIconDeactiveColor,
                    ),
            ),
            if (index == 3)
              BlocBuilder<NotificationsCubit, bool>(
                builder: (context, hasNew) {
                  if (hasNew) {
                    return PositionedDirectional(
                      end: 0,
                      top: 4,
                      child: Container(
                        width: 16,
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppColors.greenColor,
                          borderRadius: BorderRadius.circular(6.5),
                        ),
                        padding: const EdgeInsetsDirectional.only(
                          top: 0,
                        ),
                        child: Center(
                          child: Text(
                            AppLocalizations.of(context)!.newTag,
                            style: TextStyles.textSmallBold.copyWith(
                              fontSize: 6,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    );
                  } else {
                    return const Offstage();
                  }
                },
              ),
          ],
        ),
      ),
    );
  }

  Future checkDeepLink() async {
    // ignore: unused_local_variable
    StreamSubscription sub;
    try {
      //print("checkDeepLink");

      sub = appLinks.uriLinkStream.listen((Uri uri) {
        //print("initialLink22: $uri");
        var id = uri.toString().split('?')[1];
        // ignore: use_build_context_synchronously
        Navigator.of(context)
            .pushNamed(SharedCarDetailPage.routeName, arguments: id);
      }, onError: (err) {
        AppUtil.captureException(err);
      });
    } on PlatformException catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    } on Exception catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  Future<void> _setupLocalNotifications() async {
    if (!kIsWeb) {
      channel = const AndroidNotificationChannel(
        'high_importance_channel', // id
        'High Importance Notifications', // title
        description:
            "This channel is used for important notifications.", // description
        importance: Importance.max,
      );

      flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

      const AndroidInitializationSettings initializationSettingsAndroid =
          AndroidInitializationSettings('ic_launcher_foreground');
      const DarwinInitializationSettings initializationSettingsIOS =
          DarwinInitializationSettings(
              // onDidReceiveLocalNotification: (id, title, body, payload) async {
              //   var userInfo = ChatDataModel.fromMap(json.decode(payload));
              //   Navigator.of(context).pushNamed(
              //     ChatPage.routeName,
              //     arguments: userInfo,
              //   );
              //   return true;
              // },
              );
      const InitializationSettings initializationSettings =
          InitializationSettings(
        android: initializationSettingsAndroid,
        iOS: initializationSettingsIOS,
      );
      await flutterLocalNotificationsPlugin.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: (response) async {
          if (response.payload!.isNotEmpty) {
            if (response.payload == "notification") {
              BlocProvider.of<NavManagerCubit>(
                context,
                listen: false,
              ).changePage(3);
            } else {
              var userInfo = ChatDataModel.fromMap(
                json.decode(response.payload!),
              );
              Navigator.of(context).pushNamed(
                ChatPage.routeName,
                arguments: userInfo,
              );
            }
          }
        },
      );

      /// Create an Android Notification Channel.
      ///
      /// We use this channel in the `AndroidManifest.xml` file to override the
      /// default FCM channel to enable heads up notifications.
      await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);

      /// Update the iOS foreground notification presentation options to allow
      /// heads up notifications.
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
    }
  }

  Future<void> _setupNotificatonListeners() async {
    if (controller.getIsLoggedIn) {
      var fcmToken = await FirebaseMessaging.instance.getToken(
        vapidKey: kIsWeb
            ? 'BBMlSCID5vRIMOFyDta3DixPbXIHkZLxNzNDjRMj2HGsnuYK3TEh7LJ2ei1pj6Z1aon0EmgVVJhOQlDJCEE5YmU'
            : null,
      );

      controller.updateFcmToken(fcmToken);
      _handleFcmToken.updateFcmToken(fcmToken);
      FirebaseUtil.updateUserDataInFirebase();

      FirebaseMessaging.onMessage.listen(
        (RemoteMessage message) {
          Map<String, dynamic> data = message.data;
          late ChatDataModel userInfo;
          if (data["mode"] != null) {
            if (data["mode"] == "chat") {
              userInfo = ChatDataModel(
                username: data["UserName"],
                userImage: data["UserProfileImage"],
                chatId: FirebaseUtil.getChatId(
                  FirebaseUtil.auth.currentUser!.uid,
                  data["UserId"],
                ),
                userId: data["UserId"],
                myId: FirebaseUtil.auth.currentUser!.uid,
                userUUID: data["UserBackendId"],
                myUUID: controller.getUserId,
              );
            }

            String? chattingWith = BlocProvider.of<ChattingWithCubit>(
              context,
              listen: false,
            ).state;

            if (data["mode"] == "chat") {
              if (chattingWith != userInfo.userId) {
                if (kIsWeb) {
                  AppUtil.showToast(message.notification!.title!);
                } else {
                  RemoteNotification? notification = message.notification;
                  if (notification != null) {
                    flutterLocalNotificationsPlugin.show(
                      notification.hashCode,
                      notification.title,
                      notification.body,
                      NotificationDetails(
                          android: AndroidNotificationDetails(
                            channel.id,
                            channel.name,
                            channelDescription: channel.description,
                            icon: null,
                          ),
                          iOS: const DarwinNotificationDetails(
                            badgeNumber: 1,
                            sound: 'default',
                            presentAlert: true,
                            presentBadge: true,
                            presentSound: true,
                          )),
                      payload: json.encode(userInfo.toMap()),
                    );
                  }
                }
              }
            } else {
              if (kIsWeb) {
                AppUtil.showToast(message.notification!.title!);
              } else {
                RemoteNotification? notification = message.notification;
                if (notification != null) {
                  BlocProvider.of<NotificationsCubit>(context, listen: false)
                      .updateStatus();
                  flutterLocalNotificationsPlugin.show(
                    notification.hashCode,
                    notification.title,
                    notification.body,
                    NotificationDetails(
                        android: AndroidNotificationDetails(
                          channel.id,
                          channel.name,
                          channelDescription: channel.description,
                          icon: null,
                        ),
                        iOS: const DarwinNotificationDetails(
                          badgeNumber: 1,
                          sound: 'default',
                          presentAlert: true,
                          presentBadge: true,
                          presentSound: true,
                        )),
                    payload: "notification",
                  );
                }
              }
            }
          }
        },
      );
    }
  }

  void _fcmTokenRefreshListener() {
    FirebaseMessaging.instance.onTokenRefresh.listen((fcmToken) {
      if (controller.getFcmToken != fcmToken) {
        controller.updateFcmToken(fcmToken);
        _handleFcmToken.updateFcmToken(fcmToken);
        FirebaseMessaging.instance
            .getToken(
                vapidKey: kIsWeb
                    ? 'BBMlSCID5vRIMOFyDta3DixPbXIHkZLxNzNDjRMj2HGsnuYK3TEh7LJ2ei1pj6Z1aon0EmgVVJhOQlDJCEE5YmU'
                    : null)
            .then(
              (fcmToken) => FirebaseUtil.updateUserDataInFirebase(),
            );
      }
    });
  }

  void _handleNotificationOpens() {
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        Map<String, dynamic> data = message.data;
        // debugPrint(data["fromUser"].toString());
        if (data["mode"] != null) {
          if (data["mode"] == "chat") {
            var userInfo = ChatDataModel(
              username: data["UserName"],
              userImage: data["UserProfileImage"],
              chatId: FirebaseUtil.getChatId(
                FirebaseUtil.auth.currentUser!.uid,
                data["UserId"],
              ),
              userId: data["UserId"],
              myId: FirebaseUtil.auth.currentUser!.uid,
              userUUID: data["UserBackendId"],
              myUUID: controller.getUserId,
            );
            Navigator.pushNamed(
              context,
              ChatPage.routeName,
              arguments: userInfo,
            );
          } else if (data["mode"] == "notification") {
            BlocProvider.of<NavManagerCubit>(context, listen: false)
                .changePage(3);
          }
        }
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      //print('A new onMessageOpenedApp event was published!');
      Map<String, dynamic> data = message.data;
      // debugPrint(data["fromUser"].toString());
      if (data["mode"] != null) {
        if (data["mode"] == "chat") {
          var userInfo = ChatDataModel(
            username: data["UserName"],
            userImage: data["UserProfileImage"],
            chatId: FirebaseUtil.getChatId(
              FirebaseUtil.auth.currentUser?.uid ?? "",
              data["UserId"],
            ),
            userId: data["UserId"],
            myId: FirebaseUtil.auth.currentUser?.uid ?? "",
            userUUID: data["UserBackendId"],
            myUUID: controller.getUserId,
          );
          Navigator.pushNamed(
            context,
            ChatPage.routeName,
            arguments: userInfo,
          );
        } else if (data["mode"] == "notification") {
          BlocProvider.of<NavManagerCubit>(context, listen: false)
              .changePage(3);
        }
      }
    });
  }

  Future<bool> onBackPressed() async {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
      currentBackPressTime = now;
      AppUtil.showToast(
        AppLocalizations.of(context)!.toExitClickOneMoreTime,
      );
      return Future.value(false);
    }
    return Future.value(true);
  }
}

class _TapTargetSwapWidget extends StatelessWidget {
  const _TapTargetSwapWidget({
    Key? key,
    required this.iconString,
    required this.index,
  }) : super(key: key);

  final String iconString;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 0.2,
            blurRadius: 0.2,
            offset: const Offset(0.2, 0.8), // changes position of shadow
          ),
        ],
      ),
      child: Image.asset(
        iconString,
        color: index == 2 ? null : AppColors.accentColor,
        width: 24,
        height: 24,
      ),
    );
  }
}
