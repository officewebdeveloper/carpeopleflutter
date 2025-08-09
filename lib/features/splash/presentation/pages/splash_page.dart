// ignore_for_file: use_build_context_synchronously

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../car_detail/presentation/pages/shared_car_detail_page.dart';
import '../../../language/presentation/pages/select_language_page.dart';
import '../../../login/presentation/cubit/phone_login_step_cubit.dart';
import '../../../login/presentation/pages/phone_login_page.dart';
import '../../../nav_manager/presentation/cubit/notification_cubit.dart';
import '../../../nav_manager/presentation/pages/nav_manager.dart';
import 'splash_page.ui.dart';

class SplashPage extends StatefulWidget {
  static const String routeName = '/splash';
  final String? id;

  const SplashPage({
    Key? key,
    this.id,
  }) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  late GetStorageController _controller;
  final appLinks = AppLinks();
  String? _language;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => runAfterBuild(context));
  }

  @override
  Widget build(BuildContext context) {
    _initComponent();

    return const SplashPageView();
  }

  void runAfterBuild(BuildContext context) {
    // ! NAVIGATE TO MAIN SCREEN AFTER 3 SECONDS
    final bool isLoggedIn = _controller.getIsLoggedIn;
    BlocProvider.of<NotificationsCubit>(context, listen: false).updateStatus();
    Future.delayed(
      const Duration(seconds: 3),
      () async {
        try {
          SystemChrome.setSystemUIOverlayStyle(
            const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              systemNavigationBarIconBrightness: Brightness.light,
              systemNavigationBarColor: AppColors.navigationBarColor,
            ),
          );
          if (widget.id == null) {
            if (kIsIOS) {
              try {
                final initialLink = await appLinks.getInitialLink();
                // print("initialLink: $initialLink");
                if (initialLink != null) {
                  var id = initialLink.toString().split('?')[1];
                  if (_language == null) {
                    Navigator.of(context).pushReplacementNamed(
                        SelectLanguagePage.routeName,
                        arguments: id);
                  } else {
                    if (!isLoggedIn) {
                      context.read<PhoneLoginStepCubit>().setStep(1);
                      Navigator.of(context).pushReplacementNamed(
                          PhoneLoginPage.routeName,
                          arguments: id);
                    } else {
                      Navigator.of(context).pushReplacementNamed(
                          SharedCarDetailPage.routeName,
                          arguments: id);
                    }
                  }
                } else {
                  if (_language == null) {
                    Navigator.of(context)
                        .pushReplacementNamed(SelectLanguagePage.routeName);
                  } else {
                    if (!isLoggedIn) {
                      context.read<PhoneLoginStepCubit>().setStep(1);
                      Navigator.of(context)
                          .pushReplacementNamed(PhoneLoginPage.routeName);
                    } else {
                      Navigator.of(context)
                          .pushReplacementNamed(NavManager.routeName);
                    }
                  }
                }
                // Parse the link and warn the user, if it is not correct,
                // but keep in mind it could be `null`.
              } on PlatformException {
                if (_language == null) {
                  Navigator.of(context)
                      .pushReplacementNamed(SelectLanguagePage.routeName);
                } else {
                  if (!isLoggedIn) {
                    context.read<PhoneLoginStepCubit>().setStep(1);
                    Navigator.of(context)
                        .pushReplacementNamed(PhoneLoginPage.routeName);
                  } else {
                    Navigator.of(context)
                        .pushReplacementNamed(NavManager.routeName);
                  }
                }
              }
            } else {
              if (_language == null) {
                Navigator.of(context)
                    .pushReplacementNamed(SelectLanguagePage.routeName);
              } else {
                if (!isLoggedIn) {
                  context.read<PhoneLoginStepCubit>().setStep(1);
                  Navigator.of(context)
                      .pushReplacementNamed(PhoneLoginPage.routeName);
                } else {
                  Navigator.of(context)
                      .pushReplacementNamed(NavManager.routeName);
                }
              }
            }
          } else {
            if (_language == null) {
              Navigator.of(context).pushReplacementNamed(
                  SelectLanguagePage.routeName,
                  arguments: widget.id);
            } else {
              if (!isLoggedIn) {
                context.read<PhoneLoginStepCubit>().setStep(1);
                Navigator.of(context).pushReplacementNamed(
                    PhoneLoginPage.routeName,
                    arguments: widget.id);
              } else {
                Navigator.of(context).pushReplacementNamed(
                    SharedCarDetailPage.routeName,
                    arguments: widget.id);
              }
            }
          }
        } catch (e, s) {
          AppUtil.captureException(e, stackTrace: s);
        }
      },
    );
  }

  void _initComponent() {
    _controller = Get.put(GetStorageController());
    _language = _controller.getLanguage;

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.navigationBarColor,
      ),
    );
  }
}
