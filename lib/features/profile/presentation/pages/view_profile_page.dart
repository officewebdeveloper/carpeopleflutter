import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:universal_platform/universal_platform.dart';
// ignore: depend_on_referenced_packages
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../chat/data/models/chat_data_model.dart';
import '../../../chat/presentation/pages/chat_page.dart';
import '../../../new_car/presentation/widgets/user_info_bottom_sheet.dart';
import '../../domain/entities/user.dart';
import '../bloc/other_user_info_bloc.dart';
import '../bloc/user_ads_list_bloc.dart';
import 'view_profile_page.ui.dart';

class ViewProfilePage extends StatefulWidget {
  static const String routeName = '/viewProfile';

  const ViewProfilePage({
    Key? key,
    required this.user,
  }) : super(key: key);

  final User? user;

  @override
  State<ViewProfilePage> createState() => ViewProfilePageController();
}

class ViewProfilePageController extends State<ViewProfilePage> {
  AppLocalizations? locale;

  User? user;

  late UserAdsListBloc userAdsListBloc;
  OtherUserInfoBloc? otherUserInfoBloc;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);

    return ViewProfilePageView(this);
  }

  void _initData(BuildContext context) {
    locale = AppLocalizations.of(context);
  }

  void loadData() {
    otherUserInfoBloc!.add(OtherUserInfoByIdEvent(user?.id ?? ""));
    userAdsListBloc.add(GetUserAdsListEvent(
      user!.id,
      controller.getDefaultCarId,
    ));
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

  void onChatTap() {
    Navigator.of(context).pushNamed(
      ChatPage.routeName,
      arguments: ChatDataModel(
        username: user!.fullName!,
        userImage: user!.profileImageAddress!,
        chatId: FirebaseUtil.getChatId(
          FirebaseUtil.auth.currentUser!.uid,
          user!.firebaseUID ?? '',
        ),
        userId: user!.firebaseUID ?? '',
        myId: FirebaseUtil.auth.currentUser!.uid,
        userUUID: user!.id!,
        myUUID: controller.getUserId,
      ),
    );
  }

  void onProfileMenuTap() {
    showMaterialModalBottomSheet(
      context: context,
      builder: (context) {
        return UserInfoBottomSheet(
          user,
          showViewProfile: false,
          isInViewProfile: true,
        );
      },
      backgroundColor: Colors.transparent,
    );
  }

  void onRetry() => loadData();

  void updateUser(User? loadedUser) {
    setState(() {
      user = loadedUser;
    });
  }

  void _initComponent() {
    user = widget.user;

    Future.delayed(Duration.zero, () {
      otherUserInfoBloc = BlocProvider.of<OtherUserInfoBloc>(context);
      userAdsListBloc = BlocProvider.of<UserAdsListBloc>(
        context,
        listen: false,
      );

      loadData();
    });
  }
}
