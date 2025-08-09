import 'package:flutter_test/flutter_test.dart';
import 'package:swappy/core/util/app_util.dart';
import 'package:swappy/features/home/data/models/car_ad_model.dart';
import 'package:swappy/features/swap/data/models/swap_request_model.dart';
import 'package:swappy/features/swap/domain/entities/swap_request.dart';

void main() {
  test(
    "Function capitalizes first letter of the name",
    () {
      var name = "martin fowler";

      name = AppUtil.capitalizeName(name);

      expect(name, "Martin fowler");
    },
  );

  test(
    "Get remaining days till swap start",
    () {
      SwapRequest swapRequest = SwapRequestModel(fromToDates: [
        FromToModel(
          from: DateTime.now().add(
            const Duration(days: 7),
          ),
        )
      ]);

      var difference = getDifferneceInDays(swapRequest.fromToDates!.first.from);

      expect(difference, "7 days");
    },
  );

  test(
    "Check if email is valid",
    () {
      var result = validateEmai("Ahmad.keyhani@gmail.com ");

      expect(result, null);
    },
  );
}

String? validateEmai(String? value) {
  const String pattern =
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
  final RegExp regExp = RegExp(pattern);
  if (value == null || value.isEmpty) {
    return null;
  } else if (!regExp.hasMatch(value.trim().toLowerCase())) {
    return "Email is not valid";
  } else {
    return null;
  }
}

String getDifferneceInDays(DateTime? date, {bool isEnd = false}) {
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
          inDaysText = "1 day";
        } else {
          inDaysText = "$inDays days";
        }
      } else {
        if (inHours >= 0) {
          inDaysText = "last day";
        } else {
          inDaysText = "0 days";
        }
      }
    } else {
      if (inHours >= 24) {
        var extraHours = inHours % 24;
        if (inDays == 1) {
          inDaysText = extraHours > 0 ? "2 days" : "1 day";
        } else {
          inDaysText = "${extraHours > 0 ? inDays + 1 : inDays} days";
        }
      } else {
        if (inHours >= 0) {
          inDaysText = "1 day";
        } else {
          inDaysText = "0 days";
        }
      }
    }

    return inDaysText;
  } else {
    return "";
  }
}
