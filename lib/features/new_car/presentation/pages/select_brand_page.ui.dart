import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/select_car_model_type.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/util/car_detail_util.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../domain/entities/car_brand.dart';
import '../../domain/entities/car_model.dart';
import '../bloc/get_car_brands_bloc.dart';
import '../bloc/get_car_models_bloc.dart';
import '../bloc/select_car_brand_bloc.dart';
import '../cubit/car_details/car_detail_cylinders_cubit.dart';
import '../cubit/car_details/car_detail_fuel_cubit.dart';
import '../cubit/car_details/car_detail_type_cubit.dart';
import '../cubit/selected_car_brand_cubit.dart';
import '../cubit/selected_car_model_cubit.dart';
import '../widgets/car_brand_item.dart';
import 'select_brand_page.dart';

class SelectBrandPageView
    extends WidgetView<SelectBrandPage, SelectBrandPageController> {
  const SelectBrandPageView(SelectBrandPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: _AndroidAppBar(
        selectBrandController: state.selectBrandController,
        onQueryChanged: state.onQueryChanged,
        carModelType: state.carModelType,
      ),
      cupertinoNavBar: _IOSNavigationBar(
        selectBrandController: state.selectBrandController,
        onQueryChanged: state.onQueryChanged,
        carModelType: state.carModelType,
      ),
      body: state.carModelType == SelectCarModelType.selectBrand
          ? BlocConsumer<GetCarBrandsBloc, GetCarBrandsState>(
              listener: state.carBrandStateHandler,
              builder: (context, cbState) {
                if (cbState is GetCarBrandsLoaded) {
                  state.reloadItems(cbState);
                  return _CarBrandSearchWidget(
                    locale: state.locale,
                    selectBrandController: state.selectBrandController,
                    carBrands: state.carBrands,
                    carBrandsList: cbState.carBrnads,
                  );
                } else if (cbState is GetCarBrandsLoading) {
                  return const CustomLoadingWidget(pop: true);
                } else {
                  return const Offstage();
                }
              },
            )
          : BlocConsumer<GetCarModelsBloc, GetCarModelsState>(
              listener: state.carModelStateHandler,
              builder: (context, cmState) {
                if (cmState is GetCarModelsLoaded) {
                  state.reloadCarModels(cmState);
                  return _CarModelSearchWidget(
                    locale: state.locale,
                    selectBrandController: state.selectBrandController,
                    carModels: state.carBrands,
                    carModelsList: cmState.carModels,
                  );
                } else if (cmState is GetCarModelsLoading) {
                  return SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.accentColor),
                        ),
                      ],
                    ),
                  );
                } else {
                  return SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        CustomErrorWidget(
                          hasImage: false,
                          title: state.locale!.noResultFound,
                          message: '${state.locale!.noItemFoundFor}\n',
                        ),
                      ],
                    ),
                  );
                }
              },
            ),
    );
  }
}

class _CarBrandSearchWidget extends StatelessWidget {
  const _CarBrandSearchWidget({
    Key? key,
    required AppLocalizations? locale,
    required TextEditingController? selectBrandController,
    required this.carBrands,
    required this.carBrandsList,
  })  : _locale = locale,
        _selectBrandController = selectBrandController,
        super(key: key);

  final AppLocalizations? _locale;
  final TextEditingController? _selectBrandController;
  final List<String?> carBrands;
  final List<CarBrand> carBrandsList;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectCarBrandBloc, SelectCarBrandState>(
      builder: (context, carBrandSearch) {
        if (carBrandSearch is SelectCarBrandComplete) {
          return carBrandSearch.carBrandItems.isEmpty
              ? CustomErrorWidget(
                  hasImage: false,
                  title: _locale!.noResultFound,
                  message:
                      '${_locale!.noItemFoundFor}\n${_selectBrandController!.text.trim()}',
                )
              : ListView.builder(
                  padding: const EdgeInsetsDirectional.only(
                    top: StyleConsts.margin,
                    bottom: StyleConsts.margin,
                  ),
                  itemCount: carBrandSearch.carBrandItems.length,
                  itemBuilder: (context, index) => CarBrandItem(
                    title: carBrandSearch.carBrandItems[index],
                    onTap: () {
                      CarBrand selectedBrand = carBrandsList.firstWhere(
                          (element) =>
                              element.name ==
                              carBrandSearch.carBrandItems[index]);
                      context
                          .read<SelectedCarBrandCubit>()
                          .setSelected(selectedBrand);
                      context
                          .read<CarDetailTypeCubit>()
                          .setSelectedItem(_locale!.select);
                      context
                          .read<CarDetailFuelCubit>()
                          .setSelectedItem(_locale!.select);
                      context
                          .read<CarDetailCylindersCubit>()
                          .setSelectedItem(_locale!.select);
                      context
                          .read<SelectedCarModelCubit>()
                          .setSelected(CarModel(model: _locale!.modelDetail));
                      Navigator.of(context).pop();
                    },
                  ),
                );
        } else {
          return ListView.builder(
            padding: const EdgeInsetsDirectional.only(
              top: StyleConsts.margin,
              bottom: StyleConsts.margin,
            ),
            itemCount: carBrands.length,
            itemBuilder: (context, index) => CarBrandItem(
              title: carBrands[index],
              onTap: () {
                context
                    .read<SelectedCarModelCubit>()
                    .setSelected(CarModel(model: _locale!.modelDetail));
                context
                    .read<SelectedCarBrandCubit>()
                    .setSelected(carBrandsList[index]);
                context
                    .read<CarDetailTypeCubit>()
                    .setSelectedItem(_locale!.select);
                context
                    .read<CarDetailFuelCubit>()
                    .setSelectedItem(_locale!.select);
                context
                    .read<CarDetailCylindersCubit>()
                    .setSelectedItem(_locale!.select);
                context
                    .read<SelectedCarBrandCubit>()
                    .setSelected(carBrandsList[index]);
                Navigator.of(context).pop();
              },
            ),
          );
        }
      },
    );
  }
}

class _CarModelSearchWidget extends StatelessWidget {
  const _CarModelSearchWidget({
    Key? key,
    required AppLocalizations? locale,
    required TextEditingController? selectBrandController,
    required this.carModels,
    required this.carModelsList,
  })  : _locale = locale,
        _selectBrandController = selectBrandController,
        super(key: key);

  final AppLocalizations? _locale;
  final TextEditingController? _selectBrandController;
  final List<String?> carModels;
  final List<CarModel> carModelsList;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectCarBrandBloc, SelectCarBrandState>(
      builder: (context, state) {
        if (state is SelectCarModelComplete) {
          return state.carModelItems.isEmpty
              ? CustomErrorWidget(
                  hasImage: false,
                  title: _locale!.noResultFound,
                  message:
                      '${_locale!.noItemFoundFor}\n${_selectBrandController!.text.trim()}',
                )
              : ListView.builder(
                  padding: const EdgeInsetsDirectional.only(
                    top: StyleConsts.margin,
                    bottom: StyleConsts.margin,
                  ),
                  itemCount: state.carModelItems.length,
                  itemBuilder: (context, index) => CarBrandItem(
                    title: state.carModelItems[index],
                    onTap: () {
                      CarModel selectedModel = carModelsList.firstWhere(
                          (element) =>
                              element.model == state.carModelItems[index]);
                      context
                          .read<SelectedCarModelCubit>()
                          .setSelected(selectedModel);
                      if (selectedModel.type != null) {
                        context.read<CarDetailTypeCubit>().setSelectedItem(
                            CarDetailUtil.getCarTypeString(
                                _locale!, selectedModel.type!));
                      }

                      if (selectedModel.fuel != null) {
                        context.read<CarDetailFuelCubit>().setSelectedItem(
                            CarDetailUtil.getCarFuelString(
                                _locale!, selectedModel.fuel!));
                      }

                      if (selectedModel.cylinders != null) {
                        context.read<CarDetailCylindersCubit>().setSelectedItem(
                              CarDetailUtil.getCarCylindersString(
                                _locale!,
                                selectedModel.cylinders!,
                              ),
                            );
                      }

                      Navigator.of(context).pop();
                    },
                  ),
                );
        } else {
          return ListView.builder(
            padding: const EdgeInsetsDirectional.only(
              top: StyleConsts.margin,
              bottom: StyleConsts.margin,
            ),
            itemCount: carModels.length,
            itemBuilder: (context, index) => CarBrandItem(
              title: carModels[index],
              onTap: () {
                context
                    .read<SelectedCarModelCubit>()
                    .setSelected(carModelsList[index]);
                if (carModelsList[index].type != null) {
                  context.read<CarDetailTypeCubit>().setSelectedItem(
                      CarDetailUtil.getCarTypeString(
                          _locale!, carModelsList[index].type!));
                }

                if (carModelsList[index].fuel != null) {
                  context.read<CarDetailFuelCubit>().setSelectedItem(
                      CarDetailUtil.getCarFuelString(
                          _locale!, carModelsList[index].fuel!));
                }

                if (carModelsList[index].cylinders != null) {
                  context.read<CarDetailCylindersCubit>().setSelectedItem(
                      CarDetailUtil.getCarCylindersString(
                          _locale!, carModelsList[index].cylinders!));
                }
                Navigator.of(context).pop();
              },
            ),
          );
        }
      },
    );
  }
}

class _IOSNavigationBar extends StatelessWidget
    implements ObstructingPreferredSizeWidget {
  const _IOSNavigationBar({
    Key? key,
    required this.selectBrandController,
    required this.onQueryChanged,
    required this.carModelType,
  }) : super(key: key);

  final TextEditingController? selectBrandController;
  final Function(String value) onQueryChanged;
  final SelectCarModelType? carModelType;

  @override
  Widget build(BuildContext context) {
    return CupertinoNavigationBar(
      automaticallyImplyLeading: false,
      automaticallyImplyMiddle: false,
      backgroundColor: Colors.white,
      border: const Border(
        bottom: BorderSide(
          width: 1,
          color: AppColors.dividerColor,
        ),
      ),
      padding: EdgeInsetsDirectional.zero,
      leading: CustomBackButton(context),
      middle: BrandSearchField(
        selectBrandController: selectBrandController,
        onQueryChanged: onQueryChanged,
        carModelType: carModelType,
      ),
    );
  }

  @override
  Size get preferredSize =>
      const Size.fromHeight(kMinInteractiveDimensionCupertino);

  @override
  bool shouldFullyObstruct(BuildContext context) {
    final Color backgroundColor =
        CupertinoDynamicColor.maybeResolve(Colors.white, context) ??
            CupertinoTheme.of(context).barBackgroundColor;
    return backgroundColor.alpha == 0xFF;
  }
}

class _AndroidAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _AndroidAppBar({
    Key? key,
    required this.selectBrandController,
    required this.onQueryChanged,
    required this.carModelType,
  }) : super(key: key);

  final TextEditingController? selectBrandController;
  final Function(String value) onQueryChanged;
  final SelectCarModelType? carModelType;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kToolbarHeight,
      child: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: CustomDivider(),
        ),
        leading: CustomBackButton(context),
        title: BrandSearchField(
          selectBrandController: selectBrandController,
          onQueryChanged: onQueryChanged,
          carModelType: carModelType,
        ),
        titleSpacing: 0.0,
      ),
    );
  }

  @override
  Size get preferredSize => AppBar().preferredSize;
}

class BrandSearchField extends StatelessWidget {
  const BrandSearchField({
    Key? key,
    required this.selectBrandController,
    required this.onQueryChanged,
    required this.carModelType,
  }) : super(key: key);

  final TextEditingController? selectBrandController;
  final Function(String value) onQueryChanged;
  final SelectCarModelType? carModelType;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Container(
      width: double.maxFinite,
      margin: EdgeInsetsDirectional.only(end: kIsIOS ? 0 : StyleConsts.padding),
      key: UniqueKey(),
      height: kIsIOS ? 36 : 42,
      child: TextField(
        controller: selectBrandController,
        keyboardType: TextInputType.text,
        onChanged: onQueryChanged,
        decoration: TextFieldDecoration.inputDecorationIcon(
          context,
          carModelType == SelectCarModelType.selectBrand
              ? locale!.searchInCarBrands
              : locale!.searchInCarModels,
          null,
          const CustomIcon(
            icon: AppIcons.search,
            color: AppColors.textSubtitleColor,
            size: StyleConsts.smallIconSize,
          ),
        ),
      ),
    );
  }
}
