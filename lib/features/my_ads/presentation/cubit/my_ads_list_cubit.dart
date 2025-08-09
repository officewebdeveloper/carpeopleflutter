import 'package:bloc/bloc.dart';

import '../widgets/ad_car_item.dart';

class MyAdsListCubit extends Cubit<List<AdCarItem>> {
  MyAdsListCubit() : super([]);

  List<AdCarItem> cars = [];

  void setItems(List<AdCarItem> items) {
    cars.addAll(items);
    emit(cars);
  }

  void deleteItem(String carId) {
    cars.removeAt(cars.indexWhere(
      (element) => element.carAd.car!.id == carId,
    ));

    emit(cars);
  }
}
