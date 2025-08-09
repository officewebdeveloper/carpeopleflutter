import 'package:intl/intl.dart';
import 'package:persian_tools/persian_tools.dart';

String formatCurrency(num value) {
  ArgumentError.checkNotNull(value, 'value');

  return NumberFormat.currency(customPattern: '###,###,###', decimalDigits: 0)
      .format(value);
}

String addCommasRegExp = r'(\d)(?=(\d{3})+(?!\d))';
String exception = 'Type should be String or int';

String addSpaces(Object? number) {
  if (number is! int && number is! String && number is! double) {
    throw Exception(exception);
  }
  final numberStr = number.runtimeType is String
      ? number as String //
      : number.toString();
  final enNumberStr =
      isPersian(numberStr) ? convertFaToEn(numberStr) : numberStr;
  final decimalNumber = enNumberStr.split('.');
  final integerPart = decimalNumber[0].replaceAllMapped(
    RegExp(addCommasRegExp),
    (matched) => '${matched[1]} ',
  );
  String decimalPart;
  try {
    decimalPart = '.${decimalNumber[1]}';
    // ignore: unused_catch_clause
  } on RangeError catch (e) {
    decimalPart = '';
  }
  return integerPart + decimalPart;
}

String formatCardRegExp = r'(\d)(?=(\d{4})+(?!\d))';
String fromatCardException = 'Type should be String or int';

String formatCreditCard(Object? number) {
  if (number is! int && number is! String && number is! double) {
    throw Exception(fromatCardException);
  }
  final numberStr = number.runtimeType is String
      ? number as String //
      : number.toString();
  final enNumberStr =
      isPersian(numberStr) ? convertFaToEn(numberStr) : numberStr;
  final decimalNumber = enNumberStr.split('.');
  final integerPart = decimalNumber[0].replaceAllMapped(
    RegExp(formatCardRegExp),
    (matched) => '${matched[1]} ',
  );
  String decimalPart;
  try {
    decimalPart = '.${decimalNumber[1]}';
  // ignore: unused_catch_clause
  } on RangeError catch (e) {
    decimalPart = '';
  }
  return integerPart + decimalPart;
}
