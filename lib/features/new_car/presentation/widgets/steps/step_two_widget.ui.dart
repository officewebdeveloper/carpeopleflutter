import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:swappy/core/app_constants/app_icons.dart';
import 'package:swappy/features/new_car/presentation/widgets/number_plate_input.dart';

import '../../../../../core/colors/app_colors.dart';
import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/styles/text_styles.dart';
import '../../../../../core/widgets/custom_divider.dart';
import '../../../../../core/widgets/custom_drop_down.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/widget_view.dart';
import '../../../domain/entities/car_brand.dart';
import '../../../domain/entities/car_model.dart';
import '../../bloc/new_add_blocs/send_car_details_bloc.dart';
import '../../cubit/car_details/car_detail_color_cubit.dart';
import '../../cubit/car_details/car_detail_cylinders_cubit.dart';
import '../../cubit/car_details/car_detail_fuel_cubit.dart';
import '../../cubit/car_details/car_detail_interior_color_cubit.dart';
import '../../cubit/car_details/car_detail_kilometer_cubit.dart';
import '../../cubit/car_details/car_detail_seats_cubit.dart';
import '../../cubit/car_details/car_detail_type_cubit.dart';
import '../../cubit/car_details/car_detail_year_cubit.dart';
import '../../cubit/selected_car_brand_cubit.dart';
import '../../cubit/selected_car_model_cubit.dart';
import '../input_error_widget.dart';
import '../step_header_widget.dart';
import '../stepper_button.dart';
import 'step_two_widget.dart';

class StepTwoWidgetView
    extends WidgetView<StepTwoWidget, StepTwoWidgetController> {
  const StepTwoWidgetView(StepTwoWidgetController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StepHeaderWidget(
          step: widget.step,
        ),
        Expanded(
          child: ListView(
            children: [
              GestureDetector(
                onTap: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: <Widget>[
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsetsDirectional.only(
                          top: StyleConsts.margin,
                          bottom: StyleConsts.mediumMargin,
                          start: StyleConsts.margin,
                          end: StyleConsts.margin,
                        ),
                        padding: const EdgeInsetsDirectional.only(
                            bottom: StyleConsts.mediumMargin),
                        decoration: StyleConsts.universalDecoration,
                        child: Column(
                          children: <Widget>[
                            Container(
                              margin: const EdgeInsetsDirectional.only(
                                  top: StyleConsts.mediumMargin),
                              alignment: Alignment.centerLeft,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  _StepTitle(locale: state.locale),
                                  const CustomDivider(
                                    verticalMargin: VerticalMargin.symmetric(
                                      margin: StyleConsts.padding,
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsetsDirectional.only(
                                      start: StyleConsts.mediumMargin,
                                      end: StyleConsts.mediumMargin,
                                    ),
                                    child: Column(
                                      children: <Widget>[
                                        // ! CAR BRAND DROPDOWN
                                        NumberPlateInput(
                                          formKey: state.formKey,
                                        ),
                                        // ! CAR BRAND DROPDOWN
                                        BlocConsumer<SelectedCarBrandCubit,
                                            CarBrand>(
                                          listener: state.handleBrandState,
                                          builder: (context, carBrandResult) {
                                            state
                                                .updateCarBrand(carBrandResult);
                                            return CustomDropDown(
                                              topMargin: StyleConsts.padding,
                                              title: state.locale!.brand,
                                              hint: carBrandResult.name == ''
                                                  ? state.locale!.brandDetail
                                                  : carBrandResult.name,
                                              hintColor: carBrandResult.name ==
                                                      ''
                                                  ? AppColors.hintInputTextColor
                                                  : AppColors.textSubtitleColor,
                                              titleStartMargin:
                                                  StyleConsts.margin,
                                              onTap: state.onCarBrandTap,
                                              setError:
                                                  state.carDetailError.brand,
                                            );
                                          },
                                        ),
                                        InputErrorWidget(
                                          showError: state.carDetailError.brand,
                                          error:
                                              state.locale!.pleaseSelectBrand,
                                        ),
                                        // ! CAR MODEL DROPDOW
                                        BlocConsumer<SelectedCarModelCubit,
                                            CarModel>(
                                          listener: state.handleModelState,
                                          builder: (context, carModelItem) {
                                            state.updateCarModel(carModelItem);
                                            return CustomDropDown(
                                              topMargin: StyleConsts.padding,
                                              title: state.locale!.model,
                                              hint: carModelItem.model == ''
                                                  ? state.locale!.modelDetail
                                                  : carModelItem.model,
                                              hintColor: carModelItem.model ==
                                                      ''
                                                  ? AppColors.hintInputTextColor
                                                  : AppColors.textSubtitleColor,
                                              titleStartMargin:
                                                  StyleConsts.margin,
                                              onTap: state.onCarModelTap,
                                              setError:
                                                  state.carDetailError.model,
                                            );
                                          },
                                        ),
                                        InputErrorWidget(
                                          showError: state.carDetailError.model,
                                          error:
                                              state.locale!.pleaseSelectModel,
                                        ),
                                        // ! CAR TYPE DROPDOWN
                                        BlocConsumer<CarDetailTypeCubit,
                                            String>(
                                          listener: state.handleTypeState,
                                          builder: (context, ctState) {
                                            state.updateCarType(ctState);
                                            return _CarDetailItem(
                                              items: state.carTypes,
                                              title: state.locale!.carType,
                                              value: ctState,
                                              hint: state
                                                  .locale!.selectYourCarsType,
                                              onChanged: (value) {
                                                context
                                                    .read<CarDetailTypeCubit>()
                                                    .setSelectedItem(value);
                                              },
                                              locale: state.locale,
                                              setError:
                                                  state.carDetailError.type,
                                            );
                                          },
                                        ),
                                        InputErrorWidget(
                                          showError: state.carDetailError.type,
                                          error: state
                                              .locale!.pleaseSelectYourCarsType,
                                        ),
                                        // ! CAR INTERIOR COLOR DROPDOWN
                                        BlocConsumer<
                                            CarDetailInteriorColorCubit,
                                            String>(
                                          listener:
                                              state.handleInteriorColorState,
                                          builder: (context, cicState) {
                                            state.updateCarInteriorColor(
                                                cicState);
                                            return _CarDetailItem(
                                              items: state.carColors,
                                              title:
                                                  state.locale!.interiorColor,
                                              value: cicState,
                                              hint: state.locale!
                                                  .selectYourCarsInteriorColor,
                                              onChanged: (value) {
                                                context
                                                    .read<
                                                        CarDetailInteriorColorCubit>()
                                                    .setSelectedItem(value);
                                              },
                                              locale: state.locale,
                                              setError: state
                                                  .carDetailError.interiorColor,
                                            );
                                          },
                                        ),
                                        InputErrorWidget(
                                          showError: state
                                              .carDetailError.interiorColor,
                                          error: state.locale!
                                              .pleaseSelectYourCarsInteriorColor,
                                        ),
                                        // ! CAR COLOR DROPDOWN
                                        BlocConsumer<CarDetailColorCubit,
                                            String>(
                                          listener: state.handleColorState,
                                          builder: (context, ccState) {
                                            state.updateCarColor(ccState);
                                            return _CarDetailItem(
                                              items: state.carColors,
                                              title: state.locale!.color,
                                              value: ccState,
                                              hint: state
                                                  .locale!.selectYourCarsColor,
                                              onChanged: (value) {
                                                context
                                                    .read<CarDetailColorCubit>()
                                                    .setSelectedItem(value);
                                              },
                                              locale: state.locale,
                                              setError:
                                                  state.carDetailError.color,
                                            );
                                          },
                                        ),
                                        InputErrorWidget(
                                          showError: state.carDetailError.color,
                                          error: state.locale!
                                              .pleaseSelectYourCarsColor,
                                        ),
                                        // ! CAR YEAR DROPDOWN
                                        BlocConsumer<CarDetailYearCubit,
                                            String>(
                                          listener: state.handleYearState,
                                          builder: (context, cyState) {
                                            state.updateCarYear(cyState);
                                            return _CarDetailItem(
                                              items: state.carYearList,
                                              title: state.locale!.year,
                                              value: cyState,
                                              hint: state
                                                  .locale!.selectYourCarsYear,
                                              onChanged: (value) {
                                                context
                                                    .read<CarDetailYearCubit>()
                                                    .setSelectedItem(value);
                                              },
                                              locale: state.locale,
                                              setError:
                                                  state.carDetailError.year,
                                            );
                                          },
                                        ),
                                        InputErrorWidget(
                                          showError: state.carDetailError.year,
                                          error: state.locale!.pleaseSelectYear,
                                        ),
                                        // ! CAR KILOMETER DROPDOWN
                                        BlocConsumer<CarDetailKilometerCubit,
                                            String>(
                                          listener: state.handleMileageState,
                                          builder: (context, ckState) {
                                            state.updateCarKilometer(ckState);
                                            return _CarDetailItem(
                                              items: state.carKilometerList,
                                              title: state.locale!.kilometer,
                                              value: ckState,
                                              hint: state.locale!
                                                  .selectYourCarsKilometer,
                                              onChanged: (value) {
                                                context
                                                    .read<
                                                        CarDetailKilometerCubit>()
                                                    .setSelectedItem(value);
                                              },
                                              locale: state.locale,
                                              setError:
                                                  state.carDetailError.mileage,
                                            );
                                          },
                                        ),
                                        InputErrorWidget(
                                          showError:
                                              state.carDetailError.mileage,
                                          error:
                                              state.locale!.pleaseSelectMileage,
                                        ),
                                        // ! CAR FUEL DROPDOWN
                                        BlocConsumer<CarDetailFuelCubit,
                                            String>(
                                          listener: state.handleFuelState,
                                          builder: (context, cfState) {
                                            state.updateCarFuel(cfState);
                                            return _CarDetailItem(
                                              items: state.carFuel,
                                              title: state.locale!.fuel,
                                              hint: state
                                                  .locale!.selectYourCarsFuel,
                                              value: cfState,
                                              onChanged: (value) {
                                                context
                                                    .read<CarDetailFuelCubit>()
                                                    .setSelectedItem(value);
                                              },
                                              locale: state.locale,
                                              setError:
                                                  state.carDetailError.fuel,
                                            );
                                          },
                                        ),
                                        InputErrorWidget(
                                          showError: state.carDetailError.fuel,
                                          error: state
                                              .locale!.pleaseSelectYourCarsFuel,
                                        ),
                                        // ! CAR CYLINDERS DROPDOWN
                                        BlocConsumer<CarDetailCylindersCubit,
                                            String>(
                                          listener: state.handleCylinderState,
                                          builder: (context, ccsState) {
                                            state.updateCarCylinders(ccsState);
                                            return _CarDetailItem(
                                              items: state.cylinders,
                                              title: state.locale!.cylinders,
                                              hint: state.locale!
                                                  .selectYourCarsCylinders,
                                              value: ccsState,
                                              onChanged: (value) {
                                                context
                                                    .read<
                                                        CarDetailCylindersCubit>()
                                                    .setSelectedItem(value);
                                              },
                                              locale: state.locale,
                                              setError: state
                                                  .carDetailError.cylinders,
                                            );
                                          },
                                        ),
                                        InputErrorWidget(
                                          showError:
                                              state.carDetailError.cylinders,
                                          error: state.locale!
                                              .pleaseSelectYourCarsCylinders,
                                        ),
                                        // ! CAR SEATS DROPDOWN
                                        BlocConsumer<CarDetailSeatsCubit,
                                            String>(
                                          listener: state.handleSeatsState,
                                          builder: (context, csState) {
                                            state.updateCarSeats(csState);
                                            return _CarDetailItem(
                                              items: state.carSeats,
                                              title: state.locale!.seats,
                                              hint: state
                                                  .locale!.selectYourCarsSeats,
                                              value: csState,
                                              onChanged: (value) {
                                                context
                                                    .read<CarDetailSeatsCubit>()
                                                    .setSelectedItem(value);
                                              },
                                              locale: state.locale,
                                              setError:
                                                  state.carDetailError.seats,
                                            );
                                          },
                                        ),
                                        InputErrorWidget(
                                          showError: state.carDetailError.seats,
                                          error: state.locale!
                                              .pleaseSelectYourCarsSeats,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        // ! ACTION BUTTONS
        BlocListener<SendCarDetailsBloc, SendCarDetailsState>(
          listener: state.senderCarDetailHandler,
          child: StepperButton(
            title: state.locale!.next,
            onTapNext: state.onNextTap,
          ),
        ),
      ],
    );
  }
}

class _StepTitle extends StatelessWidget {
  const _StepTitle({
    Key? key,
    required this.locale,
  }) : super(key: key);

  final AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(start: StyleConsts.mediumMargin),
      child: Text(
        locale!.carDetail,
        textAlign: TextAlign.justify,
        style: TextStyles.textMediumBold.copyWith(
          fontSize: 16,
        ),
      ),
    );
  }
}

class _CarDetailItem extends StatelessWidget {
  const _CarDetailItem({
    Key? key,
    required this.title,
    required this.value,
    required this.hint,
    required this.items,
    required this.onChanged,
    required this.locale,
    this.setError = false,
  }) : super(key: key);

  final String title;
  final String value;
  final String hint;
  final List<String>? items;
  final dynamic Function(String) onChanged;
  final AppLocalizations? locale;
  final bool setError;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          alignment: Alignment.centerLeft,
          margin: const EdgeInsetsDirectional.only(
            start: StyleConsts.margin,
            bottom: 2,
            top: StyleConsts.padding,
          ),
          child: Text(
            title,
            style: TextStyles.textMediumBold,
          ),
        ),
        Container(
          decoration: StyleConsts.boxBorder.copyWith(
            border: Border.all(
              color: setError ? AppColors.colorRed : AppColors.borderColor2,
            ),
          ),
          height: 48,
          width: double.infinity,
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              hint: Text(
                hint,
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.hintInputTextColor,
                ),
              ),
              value: value == locale!.select ? null : value,
              items: items!
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e,
                        style: TextStyles.textSmall
                            .copyWith(color: AppColors.textSubtitleColor),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  onChanged(value);
                }
              },
              elevation: 8,
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              dropdownColor: Colors.white,
              icon: const CustomIcon(
                icon: AppIcons.dropdown,
                color: AppColors.selectiveInputIconColor,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
          ),
        ),
        // CustomDropdownButton(
        //   isDense: true,
        //   elevation: 8,
        //   showError: setError,
        //   hint: Text(
        //     hint,
        //     style: TextStyles.textSmall.copyWith(
        //       color: AppColors.hintInputTextColor,
        //     ),
        //   ),
        //   value: value == locale!.select ? null : value,
        //   items: [
        //     ...items!
        //         .map(
        //           (e) => DropdownMenuItem(
        //             value: e,
        //             child: Text(
        //               e,
        //               style: TextStyles.textSmall
        //                   .copyWith(color: AppColors.textSubtitleColor),
        //             ),
        //           ),
        //         )
        //         .toList(),
        //   ],
        //   onChanged: onChanged,
        // ),
      ],
    );
  }
}
