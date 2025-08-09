import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/car_classes_bloc.dart';
import 'car_classes_page.ui.dart';

class CarClassesPage extends StatelessWidget {
  static const String routeName = '/carCategories';
  const CarClassesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    getCarClasses(context);
    return CarClassesPageView(this);
  }
}

void getCarClasses(BuildContext context) {
  BlocProvider.of<CarClassesBloc>(context, listen: false).add(
    const GetCarClassesEvent(),
  );
}
