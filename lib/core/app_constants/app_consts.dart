import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:universal_platform/universal_platform.dart';

import '../models/app_environment.dart';

bool kIsIOS = UniversalPlatform.isIOS;
bool kIsWeb = UniversalPlatform.isWeb;
bool kIsAndroid = UniversalPlatform.isAndroid;

class AppConsts {
  static const String phonePrefix =
      environment == Environment.PROD ? "+46" : "+";
  static const String supportPhone = "+460282093692";
  static const String supportPhoneFormatted = "+46 0282 093 692";
  static const String baseApiUrl = "https://api.swappy.ae/api/v1.0";
  static const String privacyPolicyUrl = "www.carpeople.com/privacyPolicy";
  static const String termsAndConditionsUrl =
      "www.carpeople.com/termsAndConditions";
  static const String shareBaseUrl = "https://carpeople.com/viewCarDetail";

  static const Duration otpTimeout = Duration(seconds: 120);
  static const Duration httpTimeout = Duration(seconds: 10);

  // Center of Stockholm
  static const LatLng mapCenter = LatLng(
    59.3293,
    18.0686,
  );

  static const String cvcHintText = "367";
  static const String expirationHintText = "04/25";
  static const String creditCardHintText = "4242 4242 4242 4242";

  static const String fontFamily = "IRANSans";

  static const int imageWidth = 1280;
  static const int imageHeight = 720;
  static const int profileImageSize = 1024;

  static const int animationShort = 100;
  static const int animationDefault = 300;
  static const int animationLong = 500;

  static const double pickLocationZoom = 14;
  static const double viewLocationZoom = 18;

  static const int maxFieldLength = 255;
  static const int ageLength = 3;

  //! FIREBASE
  static const String swappyUsers = 'swappyUsers';
  static const String swappyChats = 'swappyChats';
  static const String chats = 'chats';
  static const String usersChatsList = 'usersChatsList';

  //! Firebase keys
  static const String users = "Users";
  static const String messages = "Messages";
  static const String chatRooms = "ChatRooms";
  static const String privateCollection = "Private";
  static const String fcmTokens = "FcmTokens";
  static const String blocks = "Blocks";
  static const String blocksDocument = "BlocksDocument";
  static const String lastWriteTimestamp = "LastWriteTimestamp";
  static const String reports = "Reports";
  static const String messageDeleteRequests = "MessageDeleteRequests";

  static const int paginationSize = 20;
  static const double scrollThreshold = 0.95;

  static const int apiItemLimit = 10;
  static const int smallItemsPaginationSize = 20;
  // Used for paginated list throttle protector
  static const Duration throttleDuration = Duration(milliseconds: 300);

  static const String apiUrlKey = "fjojoscjwsssss";
  static const String language = 'Svdodwk';
  static const String isLoggedIn = 'dvkovforo';
  static const String hasPickedForFirstTime = 'acmoohnk';
  static const String userId = "dvkoeoke";
  static const String firebaseUID = "vcrifvwsq";
  static const String driverLicense = "vndovbs";
  static const String accountBalance = "smvorvn";
  static const String accountBalanceFormatted = 'dovonribn';
  static const String bio = "svodovnonr";
  static const String email = "vownitnbd";
  static const String fullName = "risisiiw";
  static const String phoneNumber = "cwisnpb";
  static const String userImageAddress = "jddjdjsdoa";
  static const String roundedScore = "ssdrjfj";
  static const String adTrackId = "einfipsq";
  static const String lastCompleteStep = "sovjwjspd";
  static const String defaultCar = "rtnsncbjro";
  static const String defaultCarStatus = "oqmfienw";
  static const String defaultCarId = "bxvgreoodcn";
  static const String fcmTokenKey = "cofnrowxocmd";
  static const String callAllowedKey = "cofvmfisjrorg";
  static const String iAmOnSwappyFor = "cobmdoewosxoc";
  static const String userAge = "vovobnfosodc";
  static const String userRules = "codnedosxo";
  static const String favoriteCars = "cvodnvpsdici";
  static const String licenseStatus = "vspdcnvdnos";
  static const String joinTime = "dvnsodnvs";
  static const String numberOfSwappedCars = "wisdidiendvvns";

  static const String environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: Environment.DEV,
  );

  static const String stripePublishableKey = environment != Environment.PROD
      ? "pk_test_51Jw7kLArpkQnsLcg6kaaxPEmnN2xrgT6IzZitsrYOHzA4W3ADgUen4Vg18St3P4SXfffU17xqyYdJkdua4gGUddp00KQ1Ziduv"
      : "pk_live_51KRePbLwYeQ2P6j9DsXlEmpQdIFBw6KruBphqPkgcZtyDCtCdOPw3AJPxDFt1jPswRoF11v5vrwEDAG5wePbJe8C00Jy3fg6Ps";

//! INTEGER VALUES
  static const int morning = 0;
  static const int afternoon = 1;
  static const int evening = 2;

  static const int typeSuvCrossover = 1;
  static const int typeSedan = 2;
  static const int typePickupTruck = 3;
  static const int typeConvertible = 4;
  static const int typeCoupe = 5;
  static const int typeHatchBack = 6;
  static const int typeVan = 7;
  static const int typeTruck = 8;
  static const int typeBus = 9;
  static const int typeOther = -1;

  static const int fuelHybrid = 1;
  static const int fuelGasoline = 2;
  static const int fuelElectric = 3;
  static const int fuelDiesel = 4;

  static const int allDays = 1;
  static const int allWeekends = 2;
  static const int specificDates = 3;

  static const int cylindersHybrid = 0;
  static const int cylinders4 = 4;
  static const int cylinders6 = 6;
  static const int cylinders8 = 8;
  static const int cylinders12 = 12;
  static const int cylindersNone = -1;

  static const int colorBeige = 1;
  static const int colorBlack = 2;
  static const int colorBlue = 3;
  static const int colorBrown = 4;
  static const int colorBurgundy = 5;
  static const int colorGold = 6;
  static const int colorGreen = 7;
  static const int colorGreySilver = 8;
  static const int colorOrange = 9;
  static const int colorPink = 10;
  static const int colorPurple = 11;
  static const int colorRed = 12;
  static const int colorTan = 13;
  static const int colorTeal = 14;
  static const int colorWhite = 15;
  static const int colorYellow = 16;
  static const int colorOtherColor = -1;
}
