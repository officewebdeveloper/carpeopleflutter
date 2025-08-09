import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../features/home/domain/entities/car_ad.dart';
import 'app_util.dart';

class TimeUtil {
  static String getTimeAgo(AppLocalizations locale, DateTime time,
      {bool inChat = false}) {
    try {
      var currentTime = DateTime.now().toLocal();
      var timeDifference = currentTime.difference(time);

      if (currentTime.year == time.year) {
        if (timeDifference.inSeconds < 60) {
          return locale.now;
        } else if (timeDifference.inMinutes < 60) {
          return '${timeDifference.inMinutes} ${locale.minAgo}';
        } else if (timeDifference.inHours < currentTime.hour + 1) {
          return inChat ? getExactTime(time.hour, time.minute) : locale.today;
        } else if (timeDifference.inDays < currentTime.weekday) {
          return inChat
              ? '${getDayString(locale, time.weekday)} ${getExactTime(time.hour, time.minute)}'
              : getDayString(locale, time.weekday);
        } else {
          return inChat
              ? '${getMonthName(locale, time.month)} ${formatIntTxt(time.day)} ${getExactTime(time.hour, time.minute)}'
              : '${getMonthName(locale, time.month)} ${formatIntTxt(time.day)}';
        }
      } else {
        return inChat
            ? '${time.year.toString().substring(2)}.${formatIntTxt(time.month)}.${formatIntTxt(time.day)} ${getExactTime(time.hour, time.minute)}'
            : '${time.year.toString().substring(2)}.${formatIntTxt(time.month)}.${formatIntTxt(time.day)}';
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      return "";
    }
  }

  static DateTime parse(String date) {
    return DateTime.parse(date).toLocal();
  }

  static String getWithdrawTime(DateTime time) {
    return "${time.year}/${formatIntTxt(time.month)}/${formatIntTxt(time.month)} - ${formatIntTxt(time.hour)}:${formatIntTxt(time.minute)}";
  }

  static String getJoinTime(AppLocalizations locale, DateTime time) {
    return "${getMonthName(locale, time.month)} ${time.year}";
  }

  static String formatCreateDate(DateTime dateTime) {
    return "${dateTime.year}/${formatIntTxt(dateTime.month)}/${formatIntTxt(dateTime.day)} - ${formatIntTxt(dateTime.hour)}:${formatIntTxt(dateTime.minute)}";
  }

  static String getFromToDateString(
    AppLocalizations locale,
    FromTo fromToDate,
  ) {
    return fromToDate.from!.month == fromToDate.to!.month
        ? '${fromToDate.from!.day} ${locale.to} ${fromToDate.to!.day} ${getMonthName(locale, fromToDate.to!.month)}'
        : '${fromToDate.from!.day} ${getMonthName(locale, fromToDate.from!.month)} ${locale.to} ${fromToDate.to!.day} ${getMonthName(locale, fromToDate.to!.month)}';
  }

  static String getFromDate(AppLocalizations locale, FromTo fromToDate) {
    return fromToDate.from!.month == fromToDate.to!.month
        ? "${fromToDate.from!.day}"
        : "${fromToDate.from!.day} ${getMonthName(locale, fromToDate.from!.month)}";
  }

  static String getToDate(AppLocalizations locale, FromTo fromToDate) {
    return "${fromToDate.to!.day} ${getMonthName(locale, fromToDate.to!.month)}";
  }

  static String? full24To12Format(AppLocalizations locale, String? time) {
    try {
      if (time == null) {
        return null;
      } else {
        int timeSingle = int.parse(time.split(':')[0]);
        if (timeSingle < 12) {
          if (timeSingle == 0) {
            return '12 ${locale.hourTagAM}';
          } else {
            return '$timeSingle ${locale.hourTagAM}';
          }
        } else {
          return '${getPMString(timeSingle)} ${locale.hourTagPM}';
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      return "";
    }
  }

  static String getPMString(int pmNumber) {
    switch (pmNumber) {
      case 13:
        return '1';
      case 14:
        return '2';
      case 15:
        return '3';
      case 16:
        return '4';
      case 17:
        return '5';
      case 18:
        return '6';
      case 19:
        return '7';
      case 20:
        return '8';
      case 21:
        return '9';
      case 22:
        return '10';
      case 23:
        return '11';
      default:
        return '12';
    }
  }

  static String getMonthName(AppLocalizations locale, int index) {
    switch (index) {
      case 1:
        return locale.january;
      case 2:
        return locale.february;
      case 3:
        return locale.march;
      case 4:
        return locale.april;
      case 5:
        return locale.may;
      case 6:
        return locale.june;
      case 7:
        return locale.july;
      case 8:
        return locale.auguest;
      case 9:
        return locale.september;
      case 10:
        return locale.october;
      case 11:
        return locale.novomber;
      case 12:
        return locale.december;
      default:
        return '';
    }
  }

  static String getExactTime(int hour, int minute) {
    return '${formatIntTxt(hour)}:${formatIntTxt(minute)}';
  }

  static String formatIntTxt(int number) {
    return number < 10 ? '0$number' : '$number';
  }

  static String getDayString(AppLocalizations locale, int day) {
    switch (day) {
      case 1:
        return locale.monday;
      case 2:
        return locale.tuesday;
      case 3:
        return locale.wednesday;
      case 4:
        return locale.thursday;
      case 5:
        return locale.friday;
      case 6:
        return locale.saturday;
      case 7:
        return locale.sunday;
      default:
        return '';
    }
  }

  static List<Map<String, DateTime?>> getAllWeekends(
    DateTime startDate,
    DateTime endDate,
  ) {
    int datesAdded = 0;
    int lastIndex = 0;

    List<Map<String, DateTime?>> dates = [];
    DateTime currentDay = startDate.weekday == 7
        ? startDate.add(const Duration(days: 1))
        : startDate;
    while (currentDay.isBefore(endDate)) {
      if (currentDay.weekday == DateTime.saturday ||
          currentDay.weekday == DateTime.sunday) {
        if (datesAdded == 0) {
          dates.add({'from': currentDay, 'to': DateTime.now()});
          datesAdded = 1;
        } else if (datesAdded == 1) {
          dates[lastIndex] = {
            'from': dates[lastIndex]['from'],
            'to': currentDay,
          };
          datesAdded = 0;
          lastIndex = lastIndex + 1;
        }
      }
      currentDay = currentDay.add(const Duration(days: 1));
    }
    return dates;
  }

  static String getCardExpDate(DateTime expDate) {
    return "${expDate.year.toString().substring(2)}/${formatIntTxt(expDate.month)}";
  }

  static DateTime zeroDateHours(DateTime dateTime) {
    return DateTime(
      dateTime.year,
      dateTime.month,
      dateTime.day,
    );
  }

  static DateTime fullDateHours(DateTime dateTime) {
    return DateTime(
      dateTime.year,
      dateTime.month,
      dateTime.day,
      23,
      59,
      59,
    );
  }

  static List<DateTime> getAllAvailableDates(
      List<Map<String, DateTime?>> dates) {
    List<DateTime> datesList = [];

    for (var i = 0; i < dates.length; i++) {
      var currentDateTime = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day - 1,
      );
      var currentDate = DateTime(
        dates[i]['from']!.year,
        dates[i]['from']!.month,
        dates[i]['from']!.day,
      );
      DateTime threshHold = DateTime(
        dates[i]['to']!.year,
        dates[i]['to']!.month,
        dates[i]['to']!.day,
      ).add(const Duration(days: 1));
      if (currentDate.isAfter(currentDateTime)) {
        while (currentDate != threshHold) {
          datesList.add(currentDate);
          currentDate = DateTime(
            currentDate.year,
            currentDate.month,
            currentDate.day,
          ).add(const Duration(days: 1));
        }
      }
    }

    //print(datesList.length);

    return datesList;
  }

  static List<DateTime> getBusyDates(List<FromTo> dates) {
    List<DateTime> datesList = [];

    for (var i = 0; i < dates.length; i++) {
      var currentDateTime = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day - 1,
      );
      var currentDate = dates[i].from!;
      DateTime threshHold = dates[i].to!.add(const Duration(days: 1));
      if (currentDate.isAfter(currentDateTime)) {
        while (currentDate != threshHold) {
          datesList.add(currentDate);
          currentDate = DateTime(
            currentDate.year,
            currentDate.month,
            currentDate.day,
          ).add(const Duration(days: 1));
        }
      }
    }

    return datesList;
  }

  static String getDateOnly(DateTime date) {
    return "${date.year}-${formatIntTxt(date.month)}-${formatIntTxt(date.day)}";
  }

  static int getDaysPassed(DateTime start) {
    DateTime endT = DateTime(
      start.year,
      start.month,
      start.day,
    );

    DateTime now = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      23,
      59,
      59,
    );

    if (now.isBefore(endT)) {
      return 0;
    } else if (areDatesEqual(endT, now)) {
      return 1;
    } else {
      return now.difference(endT).inDays;
    }
  }

  static bool areDatesEqual(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
