import 'dart:async';
import 'dart:io';

import 'package:feature_discovery/feature_discovery.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:oktoast/oktoast.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:timezone/data/latest.dart' as tz;

import 'configure_nonweb.dart' if (dart.library.html) 'configure_web.dart';
import 'core/app_constants/app_consts.dart';
import 'core/colors/app_colors.dart';
import 'core/cubit/locale_cubit.dart';
import 'core/models/app_environment.dart';
import 'core/util/get_storage_controller.dart';
import 'core/util/router.dart';
import 'core/widgets/bloc_list.dart';
import 'features/splash/presentation/pages/splash_page.dart';
import 'firebase_options.dart';
import 'injectable.dart';

void main() async {
  // TODO: Change SERVEREXCEPTION message to user readable String

  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await _setupStripe();

  configureEnvironment();

  configureDependencies();
  configureApp();

  await GetStorage.init();
  tz.initializeTimeZones();

  // Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // TODO: Update android provider for app check
  await FirebaseAppCheck.instance.activate(
    // webRecaptchaSiteKey: 'recaptcha-v3-site-key',
    androidProvider: AndroidProvider.playIntegrity,
    appleProvider: AppleProvider.appAttest,
  );

  if (!kIsAndroid) {
    _setupMessaging();
  }
  if (kIsIOS) {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true, // Required to display a heads up notification
      badge: true,
      sound: true,
    );
  }
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // await SentryFlutter.init(
  //   (options) {
  //     options.dsn =
  //         'https://96ad0c8e5335496ca7595595abe8b2e5@o1301265.ingest.sentry.io/6537119';
  //     options.tracesSampleRate = 1.0;
  //     options.sampleRate = 1.0;
  //   },
  //   appRunner: () => ),
  // );

  runApp(const MyApp());
}

void configureEnvironment() {
  const String environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: Environment.DEV,
  );

  if (environment == Environment.DEV) {
    HttpOverrides.global = MyHttpOverrides();
  }

  Environment().initConfig(environment);
}

Future<void> _setupStripe() async {
  Stripe.publishableKey = AppConsts.stripePublishableKey;
  Stripe.urlScheme = 'flutterstripe';
  await Stripe.instance.applySettings();
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  //print("Handling a background message: ${message.messageId}");
}

Future<void> _setupMessaging() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    debugPrint('User granted permission');
  } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
    debugPrint('User granted provisional permission');
  } else {
    debugPrint('User declined or has not accepted permission');
  }
}

// ignore: must_be_immutable
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GetStorageController());
    bool hasPickedForFirstTime = controller.getHasPickedForTheFirstTime;

    if (hasPickedForFirstTime) {
      controller.updateHasPickedFOrTheFirstTime(false);
    }

    return CustomMultiBlocProvider(
      child: FeatureDiscovery(
        child: kIsIOS
            ? Material(
                color: Colors.transparent,
                shadowColor: Colors.transparent,
                child: BlocBuilder<LocaleCubit, LocaleState>(
                  builder: (context, appLocale) {
                    return CupertinoApp(
                      debugShowCheckedModeBanner: false,
                      builder: (context, child) {
                        final mediaQueryData = MediaQuery.of(context);

                        return MediaQuery(
                          data: mediaQueryData.copyWith(textScaleFactor: 1.0),
                          child: OKToast(child: child!),
                        );
                      },
                      localizationsDelegates: const [
                        AppLocalizations.delegate,
                        GlobalMaterialLocalizations.delegate,
                        GlobalWidgetsLocalizations.delegate,
                        GlobalCupertinoLocalizations.delegate,
                      ],
                      navigatorObservers: [SentryNavigatorObserver()],
                      supportedLocales: const [
                        Locale('en', ''),
                        Locale('sv', ''),
                      ],
                      localeResolutionCallback: (locale, supportedLocales) =>
                          appLocale.locale,
                      locale: appLocale.locale,
                      theme: MaterialBasedCupertinoThemeData(
                        materialTheme: ThemeData(
                          scaffoldBackgroundColor: AppColors.primaryBackground,
                          // accentColor: AppColors.accentColor,
                          colorScheme: Theme.of(context)
                              .colorScheme
                              .copyWith(secondary: AppColors.accentColor),
                          primaryColor: AppColors.primaryColor,
                          primaryColorDark: AppColors.primaryColorDark,
                          appBarTheme: const AppBarTheme(
                              // brightness: Brightness.light,
                              backgroundColor: Colors.white,
                              systemOverlayStyle: SystemUiOverlayStyle.dark),
                          fontFamily: AppConsts.fontFamily,
                        ),
                      ),
                      initialRoute: SplashPage.routeName,
                      onGenerateRoute: generateRoutes,
                    );
                  },
                ),
              )
            : BlocBuilder<LocaleCubit, LocaleState>(
                buildWhen: (previous, current) => previous != current,
                builder: (context, appLocale) {
                  return MaterialApp(
                    debugShowCheckedModeBanner: false,
                    builder: (context, child) {
                      final mediaQueryData = MediaQuery.of(context);

                      return MediaQuery(
                        data: mediaQueryData.copyWith(textScaleFactor: 1.0),
                        child: OKToast(child: child!),
                      );
                    },
                    localizationsDelegates: const [
                      AppLocalizations.delegate,
                      GlobalMaterialLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],
                    supportedLocales: const [
                      Locale('en', ''),
                      Locale('sv', ''),
                    ],
                    navigatorObservers: [SentryNavigatorObserver()],
                    localeResolutionCallback: (locale, supportedLocales) =>
                        appLocale.locale,
                    locale: appLocale.locale,
                    theme: ThemeData(
                      useMaterial3: false,
                      scaffoldBackgroundColor: AppColors.primaryBackground,
                      colorScheme: Theme.of(context)
                          .colorScheme
                          .copyWith(secondary: AppColors.accentColor),
                      primaryColor: AppColors.primaryColor,
                      primaryColorDark: AppColors.primaryColorDark,
                      appBarTheme: const AppBarTheme(
                        backgroundColor: Colors.white,
                        systemOverlayStyle: SystemUiOverlayStyle.dark,
                      ),
                      fontFamily: AppConsts.fontFamily,
                    ),
                    initialRoute: SplashPage.routeName,
                    onGenerateRoute: generateRoutes,
                  );
                },
              ),
      ),
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
