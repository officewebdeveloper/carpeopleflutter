import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:universal_platform/universal_platform.dart';
// ignore: depend_on_referenced_packages
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../domain/entities/user.dart';
import '../bloc/other_user_info_bloc.dart';
import '../bloc/user_ads_list_bloc.dart';
import 'chat_profile_page.ui.dart';

class ChatProfilePage extends StatefulWidget {
  static const String routeName = '/viewChatProfile';

  const ChatProfilePage({Key? key}) : super(key: key);

  @override
  State<ChatProfilePage> createState() => ChatProfilePageController();
}

class ChatProfilePageController extends State<ChatProfilePage> {
  AppLocalizations? locale;

  User? user;

  String? userId;

  UserAdsListBloc? userAdsListBloc;

  OtherUserInfoBloc? otherUserInfoBloc;

  @override
  Widget build(BuildContext context) {
    _initData(context);

    return ChatProfilePageView(this);
  }

  void onRetry() {
    otherUserInfoBloc!.add(
      OtherUserInfoByIdEvent(userId),
    );
  }

  void loadAds() {
    userAdsListBloc!.add(GetUserAdsListEvent(
      user!.id,
      controller.getDefaultCarId,
    ));
  }

  void updateUser(OtherUserInfoLoaded otherUserState) {
    user = otherUserState.user;
  }

  void _initData(BuildContext context) {
    locale = AppLocalizations.of(context);
    userAdsListBloc = BlocProvider.of<UserAdsListBloc>(
      context,
      listen: false,
    );
    otherUserInfoBloc = BlocProvider.of<OtherUserInfoBloc>(
      context,
      listen: false,
    );

    try {
      userId = ModalRoute.of(context)!.settings.arguments as String?;
      userAdsListBloc!.add(GetUserAdsListEvent(
        userId,
        controller.getDefaultCarId,
      ));
      otherUserInfoBloc!.add(
        OtherUserInfoByIdEvent(userId),
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void _launchURL(String url) async => await canLaunchUrl(Uri.parse(url))
      ? await launchUrl(Uri.parse(url))
      : throw 'Could not launch $url';

  void onCallTap() {
    try {
      if (UniversalPlatform.isIOS) {
        _launchURL('tel:${AppUtil.iosFormattedNumber(user!.phoneNumber!)}');
      } else if (UniversalPlatform.isAndroid) {
        _launchURL('tel:${user!.phoneNumber}');
      } else {
        FlutterClipboard.copy('${user!.phoneNumber}').then(
          (value) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '${user!.phoneNumber} ${locale!.copiedToClipBoard}',
                  style: TextStyles.textSmall.copyWith(color: Colors.white),
                ),
              ),
            );
          },
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void onRetryAds() => setState(() {});
}
