import '../../features/home/presentation/cubit/car_sort_by_cubit.dart';
import '../app_constants/app_consts.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CarDetailUtil {
  static String getCarColorString(AppLocalizations locale, num carColor) {
    switch (carColor) {
      case AppConsts.colorBeige:
        return locale.beige;
      case AppConsts.colorBlack:
        return locale.black;
      case AppConsts.colorBlue:
        return locale.bLue;
      case AppConsts.colorBrown:
        return locale.brown;
      case AppConsts.colorBurgundy:
        return locale.burgundy;
      case AppConsts.colorGold:
        return locale.gold;
      case AppConsts.colorGreen:
        return locale.green;
      case AppConsts.colorGreySilver:
        return locale.greySilver;
      case AppConsts.colorOrange:
        return locale.orange;
      case AppConsts.colorPink:
        return locale.pink;
      case AppConsts.colorPurple:
        return locale.purple;
      case AppConsts.colorRed:
        return locale.red;
      case AppConsts.colorTan:
        return locale.tan;
      case AppConsts.colorTeal:
        return locale.teal;
      case AppConsts.colorWhite:
        return locale.white;
      case AppConsts.colorYellow:
        return locale.yellow;
      case AppConsts.colorOtherColor:
        return locale.otherColor;
      default:
        return locale.otherColor;
    }
  }

  static int? getCarPriceCode(AppLocalizations locale, String price) {
    if (price == locale.samePriceRange) {
      return 1;
    } else if (price == locale.moreExpensive) {
      return 2;
    } else if (price == locale.lessExpensive) {
      return 3;
    } else {
      return null;
    }
  }

  static String getCarPriceString(AppLocalizations locale, int price) {
    switch (price) {
      case 1:
        return locale.samePriceRange;
      case 2:
        return locale.moreExpensive;
      case 3:
        return locale.lessExpensive;
      default:
        return '';
    }
  }

  static int getSortCode(CarSortBy carSortBy) {
    if (carSortBy == CarSortBy.newlyAdded) {
      return 0;
    } else if (carSortBy == CarSortBy.lowerPrice) {
      return 1;
    } else if (carSortBy == CarSortBy.higherPrice) {
      return 2;
    } else {
      return 0;
    }
  }

  static int getCarColorCode(AppLocalizations locale, String color) {
    if (color == locale.beige) {
      return AppConsts.colorBeige;
    } else if (color == locale.black) {
      return AppConsts.colorBlack;
    } else if (color == locale.bLue) {
      return AppConsts.colorBlue;
    } else if (color == locale.brown) {
      return AppConsts.colorBrown;
    } else if (color == locale.burgundy) {
      return AppConsts.colorBurgundy;
    } else if (color == locale.gold) {
      return AppConsts.colorGold;
    } else if (color == locale.green) {
      return AppConsts.colorGreen;
    } else if (color == locale.greySilver) {
      return AppConsts.colorGreySilver;
    } else if (color == locale.orange) {
      return AppConsts.colorOrange;
    } else if (color == locale.pink) {
      return AppConsts.colorPink;
    } else if (color == locale.purple) {
      return AppConsts.colorPurple;
    } else if (color == locale.red) {
      return AppConsts.colorRed;
    } else if (color == locale.tan) {
      return AppConsts.colorTan;
    } else if (color == locale.teal) {
      return AppConsts.colorTeal;
    } else if (color == locale.white) {
      return AppConsts.colorWhite;
    } else if (color == locale.yellow) {
      return AppConsts.colorYellow;
    } else if (color == locale.otherColor) {
      return AppConsts.colorOtherColor;
    } else {
      return AppConsts.colorOtherColor;
    }
  }

  static String getCarTypeString(AppLocalizations locale, num carType) {
    switch (carType) {
      case AppConsts.typeOther:
        return locale.other;
      case AppConsts.typeSuvCrossover:
        return locale.suvCrossover;
      case AppConsts.typeSedan:
        return locale.sedan;
      case AppConsts.typePickupTruck:
        return locale.pickupTruck;
      case AppConsts.typeConvertible:
        return locale.convertible;
      case AppConsts.typeCoupe:
        return locale.coupe;
      case AppConsts.typeHatchBack:
        return locale.hatchBack;
      case AppConsts.typeVan:
        return locale.van;
      case AppConsts.typeTruck:
        return locale.truck;
      case AppConsts.typeBus:
        return locale.bus;
      default:
        return locale.select;
    }
  }

  static int getCarTypeCode(AppLocalizations locale, String item) {
    if (item == locale.other) {
      return AppConsts.typeOther;
    } else if (item == locale.suvCrossover) {
      return AppConsts.typeSuvCrossover;
    } else if (item == locale.sedan) {
      return AppConsts.typeSedan;
    } else if (item == locale.pickupTruck) {
      return AppConsts.typePickupTruck;
    } else if (item == locale.convertible) {
      return AppConsts.typeConvertible;
    } else if (item == locale.coupe) {
      return AppConsts.typeCoupe;
    } else if (item == locale.hatchBack) {
      return AppConsts.typeHatchBack;
    } else if (item == locale.van) {
      return AppConsts.typeVan;
    } else if (item == locale.truck) {
      return AppConsts.typeTruck;
    } else if (item == locale.bus) {
      return AppConsts.typeBus;
    } else {
      return 404;
    }
  }

  static String getCarFuelString(AppLocalizations locale, num carFuel) {
    switch (carFuel) {
      case AppConsts.fuelHybrid:
        return locale.hybrid;
      case AppConsts.fuelGasoline:
        return locale.gasoline;
      case AppConsts.fuelElectric:
        return locale.electric;
      case AppConsts.fuelDiesel:
        return locale.diesel;
      default:
        return locale.select;
    }
  }

  static int getCarFuelCode(AppLocalizations locale, String item) {
    if (item == locale.hybrid) {
      return AppConsts.fuelHybrid;
    } else if (item == locale.gasoline) {
      return AppConsts.fuelGasoline;
    } else if (item == locale.electric) {
      return AppConsts.fuelElectric;
    } else {
      return AppConsts.fuelDiesel;
    }
  }

  static String getCarCylindersString(
      AppLocalizations locale, num carCylinders) {
    switch (carCylinders) {
      case AppConsts.cylindersHybrid:
        return locale.hybrid;
      case AppConsts.cylinders4:
        return '4';
      case AppConsts.cylinders6:
        return '6';
      case AppConsts.cylinders8:
        return '8';
      case AppConsts.cylinders12:
        return '12';
      case AppConsts.cylindersNone:
        return locale.noneElectric;
      default:
        return locale.select;
    }
  }

  static int getCarCylindersCode(AppLocalizations locale, String item) {
    if (item == locale.hybrid) {
      return AppConsts.cylindersHybrid;
    } else {
      switch (item) {
        case '4':
          return AppConsts.cylinders4;
        case '6':
          return AppConsts.cylinders6;
        case '8':
          return AppConsts.cylinders8;
        case '12':
          return AppConsts.cylinders12;
        default:
          return AppConsts.cylindersNone;
      }
    }
  }

  static int getSwapTimeCode(String item) {
    switch (item) {
      case '0':
        return AppConsts.morning;
      case '1':
        return AppConsts.afternoon;
      case '2':
        return AppConsts.evening;
      default:
        return AppConsts.morning;
    }
  }

  static String swapTimeString(AppLocalizations locale, num swapTime) {
    switch (swapTime) {
      case 0:
        return "${locale.morning} (${locale.morningTime})";
      case 1:
        return "${locale.afternoon} (${locale.afternoonTime})";
      case 2:
        return "${locale.evening} (${locale.eveningTime})";
      default:
        return "N/A";
    }
  }

  static int getAvailavlityDatesCode(AppLocalizations locale, String item) {
    if (item == locale.allDays) {
      return AppConsts.allDays;
    } else if (item == locale.allWeekends) {
      return AppConsts.allWeekends;
    } else if (item == locale.selectSpecificDates) {
      return AppConsts.specificDates;
    } else {
      return 0;
    }
  }

  static String availavlityDatesString(AppLocalizations locale, num swapTime) {
    switch (swapTime) {
      case 1:
        return locale.allDays;
      case 2:
        return locale.allWeekends;
      case 3:
        return locale.selectSpecificDates;
      default:
        return "N/A";
    }
  }
}
