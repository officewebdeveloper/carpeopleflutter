import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../util/get_storage_controller.dart';

part 'locale_state.dart';

class LocaleCubit extends Cubit<LocaleState> {
  LocaleCubit() : super(const SelectedLocale(Locale('en', ''))) {
    GetStorageController controller = Get.put(GetStorageController());
    setLocale(
      controller.getLanguage ?? 'en',
    );
  }

  void setLocale(String locale) {
    emit(SelectedLocale(Locale(locale, '')));
  }
}
