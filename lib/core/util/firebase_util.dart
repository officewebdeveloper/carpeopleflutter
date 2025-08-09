// ignore_for_file: use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth/firebase_auth.dart' as fba;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../features/chat/data/models/firebase_user.dart';
import '../../features/chat/data/models/user_fcm_tokens.dart';
import '../app_constants/app_consts.dart';
import 'app_util.dart';
import 'get_storage_controller.dart';

class FirebaseUtil {
  static final db = FirebaseFirestore.instance;
  static final auth = FirebaseAuth.instance;
  static final messaging = FirebaseMessaging.instance;
  static final GetStorageController getController =
      Get.put(GetStorageController());

  static String getChatId(String firstUid, String secondUid) {
    if (firstUid.compareTo(secondUid) == 1) {
      return firstUid + secondUid;
    } else if (firstUid.compareTo(secondUid) == -1) {
      return secondUid + firstUid;
    } else {
      return "";
    }
  }

  static bool isLoggedIn() {
    return auth.currentUser != null && getController.getIsLoggedIn;
  }

  static Future<void> sendOtpCode(
    BuildContext context, {
    required String phoneNumber,
    required Function(String verificationId) onCodeSent,
  }) async {
    final auth = fba.FirebaseAuth.instance;
    if (auth.currentUser != null) {
      await auth.signOut();
    }
    try {
      await auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        timeout: AppConsts.otpTimeout,
        verificationCompleted: (fba.PhoneAuthCredential credential) {},
        verificationFailed: (fba.FirebaseAuthException e) {
          Navigator.pop(context);
          AppUtil.captureException(e);
          AppUtil.showToast(
            AppLocalizations.of(context)!.failedToVerifyPhoneNumber,
          );
        },
        codeSent: (String verificationId, int? resendToken) {
          Navigator.pop(context);
          onCodeSent(verificationId);
        },
        codeAutoRetrievalTimeout: (String verificationId) {},
      );
    } on fba.FirebaseAuthException catch (e) {
      AppUtil.captureException(e);
      Navigator.pop(context);
      debugPrint(e.toString());
      AppUtil.showToast(e.toString());
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      Navigator.pop(context);
      debugPrint(e.toString());
      AppUtil.showToast(e.toString());
    }
  }

  static Future<String?> getIdToken() async {
    if (auth.currentUser != null) {
      return await auth.currentUser!.getIdToken();
    } else {
      return "";
    }
  }

  static Future<void> updateUserDataInFirebase() async {
    try {
      if (auth.currentUser != null) {
        final userRef =
            db.collection(AppConsts.users).doc(auth.currentUser!.uid);
        final fcmTokensRef = userRef
            .collection(AppConsts.privateCollection)
            .doc(AppConsts.fcmTokens);
        final batch = db.batch();

        final userData = (await userRef.get(
          const GetOptions(
            source: Source.server,
          ),
        ))
            .data();
        final fcmTokensData = (await fcmTokensRef.get(
          const GetOptions(
            source: Source.server,
          ),
        ))
            .data();

        FirebaseUser user;
        UserFcmTokens serverFcmTokens;
        List<dynamic> fcmTokens = [];
        final updateData = FirebaseUser(
          userId: auth.currentUser!.uid,
          userBackendId: getController.getUserId,
          userName: getController.getFullName,
          userProfileImage: getController.getImageAddress,
          lastWriteTimestamp: FieldValue.serverTimestamp(),
          createdAt: FieldValue.serverTimestamp(),
          updatedAt: FieldValue.serverTimestamp(),
        );
        final fcmToken = await messaging.getToken();
        if (userData != null && fcmTokensData != null) {
          user = FirebaseUser.fromJson(userData);
          serverFcmTokens = UserFcmTokens.fromJson(fcmTokensData);

          if (serverFcmTokens.fcmTokens != null) {
            fcmTokens = serverFcmTokens.fcmTokens!;
            if (fcmToken != null) {
              if (!serverFcmTokens.fcmTokens!.contains(fcmToken)) {
                fcmTokens = serverFcmTokens.fcmTokens!;
                fcmTokens.add(fcmToken);
              }
            }
          } else {
            if (fcmToken != null) {
              fcmTokens.add(fcmToken);
            }
          }

          batch.update(
            userRef,
            updateData
                .copyWith(
                  createdAt: user.createdAt,
                )
                .toJson(),
          );
          batch.update(
            fcmTokensRef,
            serverFcmTokens.copyWith(fcmTokens: fcmTokens).toJson(),
          );
          batch.commit().then((value) => debugPrint("User updated"));
        } else {
          if (fcmToken != null) {
            fcmTokens.add(fcmToken);
          }
          await userRef.set(
            updateData.toJson(),
          );
          Future.delayed(const Duration(seconds: 1), () {
            batch.update(
              userRef,
              {
                AppConsts.lastWriteTimestamp: FieldValue.serverTimestamp(),
              },
            );
            batch.set(
              fcmTokensRef,
              UserFcmTokens(fcmTokens: fcmTokens).toJson(),
            );
            batch
                .commit()
                .then((value) => debugPrint("User created and updated"));
          });
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  static Future<void> removeCurrentFcmToken() async {
    if (auth.currentUser != null) {
      final userRef = db.collection(AppConsts.users).doc(auth.currentUser!.uid);
      final fcmTokensRef = userRef
          .collection(AppConsts.privateCollection)
          .doc(AppConsts.fcmTokens);
      final batch = db.batch();

      batch.update(
        userRef,
        {
          AppConsts.lastWriteTimestamp: FieldValue.serverTimestamp(),
        },
      );
      final fcmToken = await messaging.getToken();
      batch.update(
        fcmTokensRef,
        {
          "FcmTokens": FieldValue.arrayRemove([fcmToken])
        },
      );

      await batch.commit();
    }
  }

  static String getOtherUserId(List<dynamic>? users) {
    if (users != null) {
      if (users.length == 2) {
        if (users.first == auth.currentUser!.uid) {
          return users.last;
        } else {
          return users.last == auth.currentUser!.uid ? users.first : "";
        }
      } else {
        return "";
      }
    } else {
      return "";
    }
  }

  static String getOtherUserBackendId(List<dynamic>? users) {
    if (users != null) {
      if (users.length == 2) {
        if (users.first == controller.getUserId) {
          return users.last;
        } else {
          return users.last == controller.getUserId ? users.first : "";
        }
      } else {
        return "";
      }
    } else {
      return "";
    }
  }
}
