import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/enums/select_car_model_type.dart';
import '../../../../core/util/app_util.dart';
import '../bloc/get_car_brands_bloc.dart';
import '../bloc/get_car_models_bloc.dart';
import '../bloc/select_car_brand_bloc.dart';
import '../cubit/selected_car_brand_cubit.dart';
import 'select_brand_page.ui.dart';

class SelectBrandPage extends StatefulWidget {
  static const String routeName = '/selectBrand';

  const SelectBrandPage({Key? key}) : super(key: key);

  @override
  State<SelectBrandPage> createState() => SelectBrandPageController();
}

class SelectBrandPageController extends State<SelectBrandPage> {
  late TextEditingController selectBrandController;

  AppLocalizations? locale;

  late SelectCarBrandBloc selectCarBrandBloc;

  late GetCarBrandsBloc getCarBrandsBloc;

  late GetCarModelsBloc getCarModelsBloc;

  final List<String?> carBrands = [];

  final List<String?> carModels = [];

  final List<String?> carItems = [];

  SelectCarModelType? carModelType;

  @override
  void initState() {
    super.initState();
    selectBrandController = TextEditingController();
  }

  @override
  void dispose() {
    selectBrandController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);
    return SelectBrandPageView(this);
  }

  void reloadCarModels(GetCarModelsLoaded cmState) {
    try {
      carBrands.clear();
      carModels.clear();
      carItems.clear();
      carModels.addAll(cmState.carModels.map((e) => e.model).toList());
      carItems.addAll(carModels);
      selectCarBrandBloc.add(SearchCarModelEvent('', carItems));
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void reloadItems(GetCarBrandsLoaded state) {
    carBrands.clear();
    carModels.clear();
    carItems.clear();
    carBrands.addAll(state.carBrnads.map((e) => e.name).toList());
    carItems.addAll(carBrands);
    selectCarBrandBloc.add(SearchCarBrandEvent('', carItems));
  }

  void _initData(BuildContext context) {
    locale = AppLocalizations.of(context);

    getCarBrandsBloc = BlocProvider.of<GetCarBrandsBloc>(
      context,
      listen: false,
    );
    getCarModelsBloc = BlocProvider.of<GetCarModelsBloc>(
      context,
      listen: false,
    );
    try {
      carModelType =
          ModalRoute.of(context)!.settings.arguments as SelectCarModelType?;
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
    selectCarBrandBloc = BlocProvider.of<SelectCarBrandBloc>(
      context,
      listen: false,
    );

    if (carItems.isNotEmpty) {
      carItems.clear();
      carBrands.clear();
      carModels.clear();
    }

    if (carModelType == SelectCarModelType.selectBrand) {
      getCarBrandsBloc.add(const GetCarBrandsListEvent());
    } else {
      var brandId = BlocProvider.of<SelectedCarBrandCubit>(
        context,
        listen: false,
      ).getCarBrandId();
      getCarModelsBloc.add(
        GetCarModelsListEvent(
          brandId,
        ),
      );
    }
  }

  void carBrandStateHandler(BuildContext context, GetCarBrandsState state) {
    if (state is GetCarBrandsError) {
      AppUtil.showFailureToast(context, state.failure);
      Navigator.of(context).pop();
    }
  }

  void onQueryChanged(String value) {
    if (carModelType == SelectCarModelType.selectBrand) {
      selectCarBrandBloc.add(SearchCarBrandEvent(value, carItems));
    } else {
      selectCarBrandBloc.add(SearchCarModelEvent(value, carItems));
    }
  }

  void onBrandItemTap(List<String> carModelsList, int index) {}

  void carModelStateHandler(BuildContext context, GetCarModelsState cmState) {
    if (cmState is GetCarModelsError) {
      AppUtil.showFailureToast(context, cmState.failure);
      Navigator.of(context).pop();
    }
  }
}
