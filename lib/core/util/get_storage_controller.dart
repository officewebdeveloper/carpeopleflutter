import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../features/profile/data/models/user_model.dart';
import '../../features/profile/domain/entities/user.dart';
import '../app_constants/app_consts.dart';
import 'time_util.dart';

final controller = Get.put(GetStorageController());

class GetStorageController extends GetxController {
  final box = GetStorage();

  String? get getLanguage => box.read(AppConsts.language);
  void updateLanguage(String language) =>
      box.write(AppConsts.language, language);

  bool get getHasPickedForTheFirstTime =>
      box.read(AppConsts.hasPickedForFirstTime) ?? false;
  void updateHasPickedFOrTheFirstTime(bool val) =>
      box.write(AppConsts.hasPickedForFirstTime, val);

  String get getUserId => box.read(AppConsts.userId) ?? '';
  void updateUserId(String? val) => box.write(AppConsts.userId, val);

  String get getApiUrl => box.read(AppConsts.apiUrlKey) ?? AppConsts.baseApiUrl;
  void updateApiUrl(String? val) => box.write(AppConsts.apiUrlKey, val);

  String get getFirebaseUID => box.read(AppConsts.firebaseUID) ?? '';
  void updateFirebaseUID(String? val) => box.write(AppConsts.firebaseUID, val);

  int get getAccountBalance => box.read(AppConsts.accountBalance) ?? 0;
  void updateAccountBalance(int? val) =>
      box.write(AppConsts.accountBalance, val);

  int get getDefaultCarIndex => box.read(AppConsts.defaultCar) ?? 0;
  void updateDefaultCar(int val) => box.write(AppConsts.defaultCar, val);

  int get getDefaultCarStatus => box.read(AppConsts.defaultCarStatus) ?? 0;
  void updateDefaultCarStatus(int? val) =>
      box.write(AppConsts.defaultCarStatus, val);

  String get getDefaultCarId => box.read(AppConsts.defaultCarId) ?? '';
  void updateDefaultCarId(String? val) =>
      box.write(AppConsts.defaultCarId, val);

  bool get getIsLoggedIn => box.read(AppConsts.isLoggedIn) ?? false;
  void updateIsLoggedIn(bool val) => box.write(AppConsts.isLoggedIn, val);

  bool get getCallAllowed => box.read(AppConsts.callAllowedKey) ?? false;
  void updateCallAllowed(bool? val) => box.write(AppConsts.callAllowedKey, val);

  String get getAccountBalanceFormatted =>
      box.read(AppConsts.accountBalanceFormatted) ?? '';
  void updateAccountBalanceFormatted(String? val) =>
      box.write(AppConsts.accountBalanceFormatted, val);

  String get getEmail => box.read(AppConsts.email) ?? '';
  void updateEmail(String? val) => box.write(AppConsts.email, val);

  String get getBio => box.read(AppConsts.bio) ?? '';
  void updateBio(String? val) => box.write(AppConsts.bio, val);

  String get getPhoneNumber => box.read(AppConsts.phoneNumber) ?? '';
  void updatePhoneNumber(String? val) => box.write(AppConsts.phoneNumber, val);

  String get getFullName => box.read(AppConsts.fullName) ?? '-';
  void updateFullName(String? val) => box.write(AppConsts.fullName, val);

  int get getRoundedScore => box.read(AppConsts.roundedScore) ?? 0;
  void updateRoundedScore(int? score) =>
      box.write(AppConsts.roundedScore, score);

  int? get getLicenseStatus => box.read(AppConsts.licenseStatus);
  void updateLicenseStatus(int? status) =>
      box.write(AppConsts.licenseStatus, status);

  String get getImageAddress => box.read(AppConsts.userImageAddress) ?? '';
  void updateImageAddress(String? val) =>
      box.write(AppConsts.userImageAddress, val);

  String get getAdTrackId => box.read(AppConsts.adTrackId) ?? '';
  void updateAdTrackId(String? trackId) =>
      box.write(AppConsts.adTrackId, trackId);

  String get getFcmToken => box.read(AppConsts.fcmTokenKey) ?? '';
  void updateFcmToken(String? fcmToken) =>
      box.write(AppConsts.fcmTokenKey, fcmToken);

  String get getLastCompleteStep =>
      box.read(AppConsts.lastCompleteStep) ?? 0 as String;
  void updateLastCompleteStep(num? lastCompleteStep) => box.write(
        AppConsts.lastCompleteStep,
        lastCompleteStep,
      );
  String get getIAmOnSwappyFor => box.read(AppConsts.iAmOnSwappyFor) ?? '';
  void updateIAmOnSwappyFor(String? iAmOnSwappyFor) => box.write(
        AppConsts.iAmOnSwappyFor,
        iAmOnSwappyFor,
      );
  String get getUserRules =>
      box.read(AppConsts.userRules) ?? 'No smoking, No pets...';
  void updateUserRules(String? userRules) => box.write(
        AppConsts.userRules,
        userRules,
      );

  String get getFavoriteCars => box.read(AppConsts.favoriteCars) ?? '';
  void updateFavoriteCars(String? favoriteCars) => box.write(
        AppConsts.favoriteCars,
        favoriteCars,
      );

  DateTime get getJoinTime => TimeUtil.parse(
        box.read(AppConsts.joinTime) ?? DateTime.now().toIso8601String(),
      );

  void updateJoinTime(DateTime? joinTime) {
    box.write(
      AppConsts.joinTime,
      joinTime?.toIso8601String() ?? DateTime.now().toIso8601String(),
    );
  }

  int get getNumberOfSwappedCars =>
      box.read(AppConsts.numberOfSwappedCars) ?? 0;
  void updateNumberOfSwappedCars(int? numberOfSwappedCars) => box.write(
        AppConsts.numberOfSwappedCars,
        numberOfSwappedCars,
      );

  void updateUserInfo({
    required User user,
  }) {
    updateUserId(user.id);
    updateFirebaseUID(user.firebaseUID);
    updateAccountBalance(user.accountBalance as int?);
    updateAccountBalanceFormatted(user.accountBalanceFormatted);
    updateBio(user.bio);
    updateEmail(user.email);
    updatePhoneNumber(user.phoneNumber);
    updateFullName(user.fullName);
    updateImageAddress(user.profileImageAddress);
    updateRoundedScore(user.score?.round());
    updateCallAllowed(user.callAllowed);
    updateLicenseStatus(user.driverLicenseStatus?.toInt());
    updateIAmOnSwappyFor(user.iAmOnSwappyFor);
    updateUserRules(user.rule);
    updateFavoriteCars(user.favoriteCars);
    updateJoinTime(user.created);
    updateNumberOfSwappedCars(user.numberOfSwappedCars?.toInt());
  }

  UserModel getUserInfo() {
    return UserModel(
      id: getUserId,
      accountBalance: getAccountBalance,
      accountBalanceFormatted: getAccountBalanceFormatted,
      email: getEmail,
      bio: getBio,
      phoneNumber: getPhoneNumber,
      fullName: getFullName,
      profileImageAddress: getImageAddress,
      score: getRoundedScore,
      callAllowed: getCallAllowed,
    );
  }
}
