import 'package:timezone/standalone.dart' as tz;

final dubai = tz.getLocation('Asia/Dubai');

String toServerTime(DateTime? date) {
  if (date != null) {
    return tz.TZDateTime.from(date, dubai).toIso8601String();
  } else {
    return "";
  }
}

DateTime toServerDateTime(DateTime? date) {
  if (date != null) {
    return tz.TZDateTime.from(date, dubai);
  } else {
    return DateTime.now();
  }
}
