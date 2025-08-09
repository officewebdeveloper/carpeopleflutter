import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/enums/extend_status.dart';
import '../../../../core/enums/swap_origin.dart';
import '../../../../core/enums/swap_status.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/currency_format.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/time_util.dart';
import '../../../profile/domain/entities/comment.dart';
import '../../../swap/domain/entities/swap_request.dart';

class SwapUtil {
  static bool isReceiverPay(bool isMe, SwapRequest? request) {
    return (!isMe &&
        (request!.swapStatus == SwapStatus.pendingForReceiverPay ||
            request.swapStatus == SwapStatus.accepted));
  }

  static isSwapStarted(SwapRequest? request) {
    return request!.swapStatus != SwapStatus.newSwap;
  }

  static bool kIsSwapEnded(DateTime endDate, {required bool pastLastDay}) {
    DateTime end = DateTime(
      endDate.year,
      endDate.month,
      endDate.day,
      pastLastDay ? 23 : 0,
      pastLastDay ? 59 : 0,
      pastLastDay ? 59 : 0,
    );

    return DateTime.now().isAfter(end);
  }

  static bool hasAcceptedLocationRequest(SwapRequest? request) {
    return request!.swapLocationRes != null &&
        request.swapLocationRes!.isNotEmpty &&
        request.swapLocationRes!.last.status == 1;
  }

  static bool hasPendingLocationRequest(SwapRequest? request) {
    return request!.swapLocationRes != null &&
        request.swapLocationRes!.isNotEmpty &&
        request.swapLocationRes!.last.status == 0;
  }

  static bool isLocationRequestSender(SwapRequest? request) {
    return request!.swapLocationRes!.last.senderUser!.id ==
        controller.getUserId;
  }

  static bool hasActiveExtendTimeRequest(SwapRequest? request) {
    return request!.swapExtendTime != null &&
        request.swapExtendTime!.isNotEmpty &&
        (request.swapExtendTime!.last.extendStatus == ExtendStatus.accepted ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.completed ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForSenderPay ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForReceiverPay);
  }

  static extendTimeIsAccepted(SwapRequest? request) {
    return request!.swapExtendTime != null &&
        request.swapExtendTime!.isNotEmpty &&
        (request.swapExtendTime!.last.extendStatus == ExtendStatus.accepted ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForSenderPay ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForReceiverPay);
  }

  static bool hasAcceptedExtendTimeRequest(SwapRequest? request) {
    return request!.swapExtendTime != null &&
        request.swapExtendTime!.isNotEmpty &&
        (request.swapExtendTime!.last.extendStatus == ExtendStatus.accepted ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.completed ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForSenderPay ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForReceiverPay);
  }

  static bool extendTimeCompletedOrWaitingForOtherUserToPay(
    SwapRequest? request,
  ) {
    return (request!.swapExtendTime!.last.extendStatus ==
            ExtendStatus.completed ||
        (request.swapExtendTime!.last.senderId != controller.getUserId &&
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForSenderPay) ||
        (request.swapExtendTime!.last.senderId == controller.getUserId &&
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForReceiverPay));
  }

  static String swapDailyTitle(
    AppLocalizations locale,
    bool isMe,
    SwapRequest? request,
  ) {
    return isMe
        ? request!.perDaySenderIncome! > 0
            ? locale.dailyIncome
            : locale.dailyFee
        : request!.perDayReceiverIncome! > 0
            ? locale.dailyIncome
            : locale.dailyFee;
  }

  static String swapDailyValue(
    AppLocalizations locale,
    bool isMe,
    SwapRequest? request,
  ) {
    return isMe
        ? request!.perDaySenderIncome == 0
            ? locale.free
            : '${locale.currency} ${addSpaces(request.perDaySenderIncome! >= 0 ? request.perDaySenderIncome : request.perDaySenderIncome!.abs())}'
        : request!.perDayReceiverIncome == 0
            ? locale.free
            : '${locale.currency} ${addSpaces(request.perDayReceiverIncome! >= 0 ? request.perDayReceiverIncome : request.perDayReceiverIncome!.abs())}';
  }

  static String swapTotalAmountTitle(
    AppLocalizations? locale,
    bool isMe,
    SwapRequest? request,
  ) {
    return isMe
        ? request!.totalSenderIncome! > 0
            ? locale!.totalIncome
            : locale!.totalCost
        : request!.totalReceiverIncome! > 0
            ? locale!.totalIncome
            : locale!.totalCost;
  }

  static String swapTotalAmountValue(
    AppLocalizations? locale,
    bool isMe,
    SwapRequest? request,
  ) {
    return isMe
        ? request!.totalSenderIncome == 0
            ? locale!.free
            : hasActiveExtendTimeRequest(request)
                ? '${locale!.currency} ${addSpaces(request.totalSenderIncome! >= 0 ? request.totalSenderIncome! + request.totalSenderExtendIncome! : request.totalSenderIncome!.abs() + request.totalSenderExtendIncome!.abs())}'
                : '${locale!.currency} ${addSpaces(request.totalSenderIncome! >= 0 ? request.totalSenderIncome : request.totalSenderIncome!.abs())}'
        : request!.totalReceiverIncome == 0
            ? locale!.free
            : hasActiveExtendTimeRequest(request)
                ? '${locale!.currency} ${addSpaces(request.totalReceiverIncome! >= 0 ? request.totalReceiverIncome! + request.totalReceiverExtendIncome! : request.totalReceiverIncome!.abs() + request.totalReceiverExtendIncome!.abs())}'
                : '${locale!.currency} ${addSpaces(request.totalReceiverIncome! >= 0 ? request.totalReceiverIncome : request.totalReceiverIncome!.abs())}';
  }

  static String swapCommissionAmount(
    AppLocalizations? locale,
    bool isMe,
    SwapRequest? request,
  ) {
    return hasActiveExtendTimeRequest(request)
        ? (request!.totalCommission! + request.extendDaysTotalCommission!) == 0
            ? locale!.free
            : '${locale!.currency} ${addSpaces(request.totalCommission! + request.extendDaysTotalCommission!)}'
        : request!.totalCommission == 0
            ? locale!.free
            : "${locale!.currency} ${addSpaces(request.totalCommission)}";
  }

  static bool hasCompletedExtendStatus(SwapRequest? request) {
    return request!.swapExtendTime != null &&
        request.swapExtendTime!.isNotEmpty &&
        request.swapExtendTime!.last.extendStatus == ExtendStatus.completed;
  }

  static bool isReceiverPayComm(bool isMe, SwapRequest? request) {
    return (!isMe &&
        (request!.swapStatus == SwapStatus.pendingForReceiverPay ||
            request.swapStatus == SwapStatus.accepted));
  }

  static bool isSenderPay(bool isMe, SwapRequest? request) {
    return (isMe &&
        (request!.swapStatus == SwapStatus.pendingForSenderPay ||
            request.swapStatus == SwapStatus.accepted));
  }

  static num getPaymentAmount(bool isMe, SwapRequest? request) {
    if (isSenderPay(isMe, request) || isReceiverPay(isMe, request)) {
      if (myProfit(isMe, request)) {
        return request!.totalCommission!;
      } else {
        return request!.totalReceiverIncome!.abs() + request.totalCommission!;
      }
    } else {
      return 0;
    }
  }

  static num getPaymentAmountExtend(bool isMe, SwapRequest? request) {
    if (isExtendSenderPay(isMe, request) ||
        isExtendReceiverPay(isMe, request)) {
      if (myProfit(isMe, request)) {
        return request!.extendDaysTotalCommission!;
      } else {
        return (request!.extendDays! * request.perDayReceiverIncome!.abs()) +
            request.extendDaysTotalCommission!;
      }
    } else {
      return 0;
    }
  }

  static bool isExtendReceiverPay(bool isMe, SwapRequest? request) {
    return (!isMe &&
        (request!.swapExtendTime!.last.extendStatus == ExtendStatus.accepted ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForReceiverPay));
  }

  static bool isExtendReceiverPayComm(bool isMe, SwapRequest request) {
    return (request.swapExtendTime!.last.receiverId == controller.getUserId &&
        (request.swapExtendTime!.last.extendStatus == ExtendStatus.accepted ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForReceiverPay));
  }

  static bool isExtendSenderPayComm(bool isMe, SwapRequest request) {
    return (request.swapExtendTime!.last.senderId == controller.getUserId &&
        (request.swapExtendTime!.last.extendStatus == ExtendStatus.accepted ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForSenderPay));
  }

  static bool isExtendSenderPay(bool isMe, SwapRequest? request) {
    return (isMe &&
        (request!.swapExtendTime!.last.extendStatus == ExtendStatus.accepted ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForSenderPay));
  }

  static bool isSenderPayComm(bool isMe, SwapRequest? request) {
    return (isMe &&
        (request!.swapStatus == SwapStatus.pendingForSenderPay ||
            request.swapStatus == SwapStatus.accepted));
  }

  static Comment? getRate(String swapId, List<Comment>? comments) {
    try {
      if (comments != null && comments.isNotEmpty) {
        for (var i = 0; i < comments.length; i++) {
          if (comments[i].swap != null && comments[i].swap!.id == swapId) {
            return comments[i];
          }
        }
      } else {
        return null;
      }

      return null;
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      return null;
    }
  }

  static bool isRated(String requestId, List<Comment> comments) {
    return getRate(requestId, comments) != null;
  }

  static bool isSwapEnded(SwapRequest request, {bool pastLastDay = false}) {
    if (request.swapExtendTime != null &&
        request.swapExtendTime!.isNotEmpty &&
        request.swapExtendTime!.last.extendStatus == ExtendStatus.completed) {
      return kIsSwapEnded(
        request.swapExtendTime!.last.fromToDates!.to!,
        pastLastDay: pastLastDay,
      );
    } else {
      return kIsSwapEnded(
        request.fromToDates!.last.to!,
        pastLastDay: pastLastDay,
      );
    }
  }

  static String getSwapDaysLeft(AppLocalizations? locale, SwapRequest request) {
    if (isSwapEnded(request, pastLastDay: true)) {
      return "0 ${locale!.day} ${locale.left}";
    } else if (isBeforeSwapStart(request)) {
      return "${getDateDifferenceInDays(locale!, request.fromToDates!.first.from)} ${locale.tillStart}";
    } else {
      final endDate = getTimeRemainingTillSwapEnd(locale!, request);
      return endDate == locale.lastDay ? endDate : "$endDate ${locale.left}";
    }
  }

  static bool isSwapping(SwapRequest request) {
    return request.swapStatus == SwapStatus.swapping;
  }

  static bool isFree(SwapRequest request) {
    return request.totalSenderIncome == 0 && request.totalReceiverIncome == 0;
  }

  static bool myProfit(bool isMe, SwapRequest? request) {
    return ((isMe && request!.totalSenderIncome! > 0) ||
        (!isMe && request!.totalReceiverIncome! > 0));
  }

  static bool swapExtendTimeIsCompleted(SwapRequest? request) {
    return (request!.swapExtendTime != null &&
        request.swapExtendTime!.isNotEmpty &&
        (request.swapExtendTime!.last.extendStatus == ExtendStatus.completed ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForSenderPay ||
            request.swapExtendTime!.last.extendStatus ==
                ExtendStatus.waitingForReceiverPay));
  }

  static bool canSendExt(bool isMe, SwapRequest request) {
    return (request.swapStatus == SwapStatus.swapping &&
        !isSwapEnded(request) &&
        (request.swapExtendTime != null &&
            (request.swapExtendTime!.isEmpty ||
                (request.swapExtendTime!.isNotEmpty &&
                    (request.swapExtendTime!.last.extendStatus ==
                            ExtendStatus.canceled ||
                        request.swapExtendTime!.last.extendStatus ==
                            ExtendStatus.refused ||
                        request.swapExtendTime!.last.extendStatus ==
                            ExtendStatus.completed)))));
  }

  static bool canSendLoc(SwapRequest request) {
    return (request.swapStatus == SwapStatus.swapping &&
        (request.swapLocationRes!.isEmpty ||
            (request.swapLocationRes!.isNotEmpty &&
                (request.swapLocationRes!.last.status == 2 ||
                    request.swapLocationRes!.last.status == 3 ||
                    request.swapLocationRes!.last.status == 1))));
  }

  static double swapTimePercent(SwapRequest? request) {
    if (request!.status! < SwapStatus.swapping.index) {
      return 0.0;
    } else {
      return hasActiveExtendTimeRequest(request)
          ? (TimeUtil.getDaysPassed(request.fromToDates![0].from!) * 100) /
              request.totalDays!.toInt()
          : (TimeUtil.getDaysPassed(request.fromToDates![0].from!) * 100) /
              request.swapDays!.toInt();
    }
  }

  static bool hasSwapExtendRequest(SwapRequest? request) {
    return request!.swapStatus == SwapStatus.swapping &&
        request.swapExtendTime != null &&
        request.swapExtendTime!.isNotEmpty &&
        request.swapExtendTime!.last.status == 0;
  }

  static showRatedCard(bool isMe, SwapRequest? request) {
    return (SwapUtil.isSwapEnded(request!) &&
            request.swapStatus == SwapStatus.complete ||
        (isMe && request.swapStatus == SwapStatus.senderTookCarBack) ||
        (!isMe && request.swapStatus == SwapStatus.receiverTookCarBack));
  }

  static String handleRequestTitle(SwapOrigin swapOrigin, bool isMe,
      SwapRequest? request, AppLocalizations locale) {
    switch (swapOrigin) {
      case SwapOrigin.swapRequest:
        {
          if (isMe) {
            return locale.waitingForSwapConfirmation;
          } else {
            return locale.swapRequest;
          }
        }
      case SwapOrigin.locationRequest:
        {
          try {
            if (request!.swapLocationRes!.first.senderUser!.id ==
                controller.getUserId) {
              return locale.waitingForReqConfirm;
            } else {
              return locale.requestedSwapLocationChange;
            }
          } catch (e) {
            return "";
          }
        }
      case SwapOrigin.extendRequest:
        {
          try {
            if (request!.swapExtendTime!.first.senderId! ==
                controller.getUserId) {
              return locale.waitingForReqConfirm;
            } else {
              return locale.requestedForTimeExtend;
            }
          } catch (e) {
            return "";
          }
        }
      case SwapOrigin.swapping:
        {
          return request!.status!
              .toInt()
              .getSwapStatus()
              .displayTitle(locale, isMe, request);
        }
      default:
        return "";
    }
  }

  static String getTimeRemainingTillSwap(
    AppLocalizations locale,
    SwapRequest? request,
  ) {
    if (request != null &&
        request.fromToDates != null &&
        request.fromToDates!.isNotEmpty &&
        request.fromToDates!.first.from != null) {
      return getDateDifferenceInDays(locale, request.fromToDates!.first.from);
    } else {
      return "";
    }
  }

  static String getTimeSpentSwap(
    AppLocalizations locale,
    SwapRequest? request,
  ) {
    if (request != null &&
        request.fromToDates != null &&
        request.fromToDates!.isNotEmpty &&
        request.fromToDates!.first.from != null) {
      return getTimeSpent(locale, request.fromToDates!.first.from);
    } else {
      return "";
    }
  }

  static String getTimeRemainingTillSwapEnd(
    AppLocalizations locale,
    SwapRequest? request,
  ) {
    if (request != null) {
      if (request.swapExtendTime != null &&
          request.swapExtendTime!.isNotEmpty &&
          request.swapExtendTime!.last.extendStatus == ExtendStatus.completed) {
        return getDateDifferenceInDays(
          locale,
          request.swapExtendTime?.last.fromToDates?.to,
          isEnd: true,
        );
      } else {
        return getDateDifferenceInDays(
          locale,
          request.fromToDates?.last.to,
          isEnd: true,
        );
      }
    } else {
      return "";
    }
  }

  static bool isSwapStartTime(SwapRequest? request, bool isMe) {
    if (request != null &&
        request.fromToDates != null &&
        request.fromToDates!.isNotEmpty &&
        request.fromToDates!.first.from != null) {
      final startDate = request.fromToDates!.first.from;
      DateTime start = DateTime(
        startDate!.year,
        startDate.month,
        startDate.day,
        0,
        0,
        0,
      );
      DateTime now = DateTime.now();

      return now.isAfter(start);
    } else {
      return false;
    }
  }

  static String getTimeSpent(
    AppLocalizations locale,
    DateTime? date, {
    bool isEnd = false,
  }) {
    if (date != null) {
      DateTime dateTime = DateTime(
        date.year,
        date.month,
        date.day,
        0,
        0,
        0,
      );
      DateTime now = DateTime.now();

      var difference = now.difference(dateTime);

      var inDays = difference.inDays;
      var inHours = difference.inHours;
      String inDaysText = "";

      if (inHours >= 24) {
        if (inDays == 1) {
          inDaysText = "1 ${locale.eDay}";
        } else {
          inDaysText = "$inDays ${locale.day}";
        }
      } else {
        if (inHours >= 0) {
          inDaysText = "1 ${locale.eDay}";
        } else {
          inDaysText = "0 ${locale.day}";
        }
      }

      return inDaysText;
    } else {
      return "";
    }
  }

  static String getDateDifferenceInDays(
    AppLocalizations locale,
    DateTime? date, {
    bool isEnd = false,
  }) {
    if (date != null) {
      DateTime dateTime = DateTime(
        date.year,
        date.month,
        date.day,
        isEnd ? 23 : 0,
        isEnd ? 59 : 0,
        isEnd ? 59 : 0,
      );
      DateTime now = DateTime.now();

      Duration difference = dateTime.difference(now);
      var inDays = difference.inDays;
      var inHours = difference.inHours;

      String inDaysText = "";

      if (isEnd) {
        if (inHours >= 24) {
          if (inDays == 1) {
            inDaysText = "1 ${locale.eDay}";
          } else {
            inDaysText = "$inDays ${locale.day}";
          }
        } else {
          if (inHours >= 0) {
            inDaysText = locale.lastDay;
          } else {
            inDaysText = "0 ${locale.day}";
          }
        }
      } else {
        if (inHours >= 24) {
          var extraHours = inHours % 24;
          if (inDays == 1) {
            inDaysText =
                extraHours > 0 ? "2 ${locale.day}" : "1 ${locale.eDay}";
          } else {
            inDaysText =
                "${extraHours > 0 ? inDays + 1 : inDays} ${locale.day}";
          }
        } else {
          if (inHours >= 0) {
            inDaysText = "1 ${locale.eDay}";
          } else {
            inDaysText = "0 ${locale.day}";
          }
        }
      }

      return inDaysText;
    } else {
      return "";
    }
  }

  static bool isMe(SwapRequest swap) {
    return swap.senderSwapAdReq!.user!.id == controller.getUserId;
  }

  static bool canShowScore(bool isMe, SwapRequest? request) {
    return isMe
        ? request!.receiverSwapAdReq!.user!.score != null &&
            request.receiverSwapAdReq!.user!.score! != 0
        : request!.senderSwapAdReq!.user!.score != null &&
            request.senderSwapAdReq!.user!.score != 0;
  }

  static bool isBeforeSwapStart(SwapRequest request) {
    final now = DateTime.now().toLocal();

    final dateTime = DateTime(
      now.year,
      now.month,
      now.day,
      23,
      59,
      59,
    );

    return request.fromToDates != null &&
        dateTime.isBefore(request.fromToDates!.first.from!.toLocal());
  }
}
