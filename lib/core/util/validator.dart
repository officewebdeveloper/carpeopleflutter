import 'package:credit_card_type_detector/constants.dart';
import 'package:credit_card_type_detector/models.dart';
import 'package:credit_card_validator/credit_card_validator.dart';
import 'package:credit_card_type_detector/credit_card_type_detector.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../enums/validation_error.dart';

class Validator {
  static String? validateEmai(AppLocalizations? locale, String? value) {
    const String pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    final RegExp regExp = RegExp(pattern);
    if (value == null || value.isEmpty) {
      return null;
    } else if (!regExp.hasMatch(value.trim().toLowerCase())) {
      return locale!.emailIsNotValid;
    } else {
      return null;
    }
  }

  static String? validateTicketTitle(AppLocalizations locale, String? value) {
    if (value != null && value.isNotEmpty) {
      if (value.length < 3) {
        return locale.titleShouldBeAtLeast3Characters;
      } else {
        return null;
      }
    } else {
      return locale.fieldCannotBeEmpty;
    }
  }

  static String? validateEmailOptional(AppLocalizations locale, String? value) {
    const String pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    final RegExp regExp = RegExp(pattern);
    if (value == null || value.isEmpty) {
      return null;
    } else if (!regExp.hasMatch(value)) {
      return locale.emailIsNotValid;
    } else {
      return null;
    }
  }

  static String? validatePhoneNumber(
    AppLocalizations locale,
    String? value,
  ) {
    if (value != null && value.isEmpty) {
      return locale.fieldCannotBeEmpty;
    } else if (value != null && value.length < 9) {
      return locale.numberIsNotValid;
    } else {
      return null;
    }
  }

  static LoginError? validateValidationCode(String value) {
    if (value.isEmpty) {
      return LoginError.fieldNotEmpty;
    } else if (value.length < 4) {
      return LoginError.phoneNumberLessThanRequiredDigits;
    } else if (value.length > 4) {
      return LoginError.phoneNumberMoreThanRequiredDigits;
    } else {
      return null;
    }
  }

  static String? validateNameProfile(AppLocalizations? locale, String value) {
    const pattern = r'^[a-zA-Z\s ‎]*$';
    final RegExp regExp = RegExp(pattern);
    if (value.isEmpty) {
      return locale!.fieldCannotBeEmpty;
    } else if (value.length < 3) {
      return locale!.nameCannotBeLessThan3Letters;
    } else if (!regExp.hasMatch(value)) {
      return locale!.nameShouldOnlyContainLetters;
    } else {
      return null;
    }
  }

  static String? validateExtraText(AppLocalizations locale, String? value) {
    if (value != null && value.isNotEmpty) {
      if (value.length > 2000) {
        return locale.textCannotBeMoreThan2000Letters;
      } else {
        return null;
      }
    } else {
      return locale.pleaseAddSomeDetailsAboutYourCar;
    }
  }

  static String? validateNumberPlate(AppLocalizations locale, String? value) {
    if (value != null && value.isNotEmpty) {
      if (value.length != 6) {
        return locale.plateNumberShouldBe6Characters;
      } else {
        return null;
      }
    } else {
      return null;
    }
  }

  static String? validateName(AppLocalizations locale, String? value) {
    const pattern = r'^[a-zA-Z\s ‎]*$';
    final RegExp regExp = RegExp(pattern);
    if (value != null && value.isNotEmpty) {
      if (value.length < 3) {
        return locale.nameCannotBeLessThan3Letters;
      } else if (!regExp.hasMatch(value)) {
        return locale.nameShouldOnlyContainLetters;
      } else {
        return null;
      }
    } else {
      return locale.fieldCannotBeEmpty;
    }
  }

  static CarDetailError? validateYear(String value) {
    if (value.isEmpty) {
      return CarDetailError.fieldNotEmpty;
    } else if (value.length < 4) {
      return CarDetailError.cannotBeLessThanRequestedLength;
    } else if (value.length > 4) {
      return CarDetailError.cannotBeMoreThanRequestedLength;
    } else if (int.parse(value) < 1980) {
      return CarDetailError.cannotBeLessThan1980;
    } else if (int.parse(value) >
        DateTime.now().add(const Duration(days: 800)).year) {
      return CarDetailError.cannotBeMoreThanCurrentYear;
    } else {
      return null;
    }
  }

  static CarDetailError? validateKilometer(String value) {
    if (value.isEmpty) {
      return CarDetailError.fieldNotEmpty;
    } else if (value.length > 10) {
      return CarDetailError.cannotBeMoreThanRequestedLength;
    } else {
      return null;
    }
  }

  static String? validateWithdrawAmount(
    AppLocalizations locale,
    String? value,
    int amount,
  ) {
    if (value != null && value.isNotEmpty) {
      if (int.parse(value) <= 0) {
        return locale.amountCannotBeLessThanZero;
      } else if (int.parse(value) > amount) {
        return locale.amountCannotBeMoreThanWalletBalance;
      } else {
        return null;
      }
    } else {
      return locale.fieldCannotBeEmpty;
    }
  }

  static String? validateCreditCardNumber(
    AppLocalizations locale,
    String? ccNum,
  ) {
    final CreditCardValidator ccValidator = CreditCardValidator();

    if (ccNum != null && ccNum.isNotEmpty) {
      final ccNumResult = ccValidator.validateCCNum(ccNum);
      if (ccNum.length < 16) {
        return locale.creditCardLengthShouldBeAtLeast16;
      } else {
        if (ccNumResult.isValid && ccNumResult.isPotentiallyValid) {
          if (ccNumResult.ccType.type != TYPE_VISA &&
              ccNumResult.ccType.type != TYPE_MASTERCARD) {
            return locale.onlyVisaAndMasterCardsAreAllowed;
          } else {
            return null;
          }
        } else {
          switch (ccNumResult.message) {
            case 'Invalid credit card number':
              return locale.creditCardNumberIsInvalid;
            case 'No input or contains non-numerical characters':
              return locale.noInputOrContainsNonNumericalChars;
            case 'Card number is greater than 19 digits':
              return locale.creditCardNumberCannotBeLongerThan19Digits;
            default:
              return null;
          }
        }
      }
    } else {
      return locale.fieldCannotBeEmpty;
    }
  }

  static String? validateBio(AppLocalizations locale, String value) {
    if (value.length > 200) {
      return locale.bioCannotBeMoreThan200Letters;
    } else {
      return null;
    }
  }

  static String? validateContactMessage(
    AppLocalizations locale,
    String? value,
  ) {
    if (value != null && value.isNotEmpty) {
      if (value.length > 400) {
        return locale.messageCannotBeMoreThan400Letters;
      } else {
        return null;
      }
    } else {
      return locale.fieldCannotBeEmpty;
    }
  }

  static ValidationError? validatePassword(String value) {
    const String pattern = r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{4,}$';
    final RegExp regExp = RegExp(pattern);
    if (value.isEmpty) {
      return ValidationError.notEmpty;
    } else if (value.length < 4) {
      return ValidationError.isShortPassword;
    } else if (!regExp.hasMatch(value)) {
      return ValidationError.containLettersAndNumbersPassword;
    } else {
      return null;
    }
  }

  static ValidationError? validateConfirmPassword(String value) {
    const String pattern = r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{4,}$';
    final RegExp regExp = RegExp(pattern);
    if (value.isEmpty) {
      return ValidationError.notEmpty;
    } else if (value.length < 4) {
      return ValidationError.isShortPassword;
    } else if (!regExp.hasMatch(value)) {
      return ValidationError.containLettersAndNumbersPassword;
    }
    return null;
  }

  static bool validationEqual(String currentValue, String checkValue) {
    if (currentValue == checkValue) {
      return true;
    } else {
      return false;
    }
  }
}
