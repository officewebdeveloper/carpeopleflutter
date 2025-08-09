// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:flutter_xlider/flutter_xlider.dart';
// import 'package:persian_tools/persian_tools.dart';

// import '../../../../core/colors/app_colors.dart';
// import '../../../../core/styles/style_consts.dart';
// import '../../../../core/styles/text_styles.dart';
// import '../../../../core/widgets/custom_drop_down_menu.dart';
// import '../../data/models/price_model.dart';
// import '../cubit/filter_cubits/filter_car_price_cubit.dart';

// class PriceWidget extends StatefulWidget {
//   const PriceWidget({Key? key}) : super(key: key);

//   @override
//   State<PriceWidget> createState() => _PriceWidgetState();
// }

// class _PriceWidgetState extends State<PriceWidget> {
//   AppLocalizations? _locale;

//   @override
//   Widget build(BuildContext context) {
//     _locale = AppLocalizations.of(context);
//     List<String> priceTypes = [
//       _locale!.all,
//       _locale!.free,
//       _locale!.earn,
//       _locale!.pay,
//     ];
//     return BlocBuilder<FilterCarPriceCubit, PriceModel>(
//       builder: (context, state) {
//         return Column(
//           children: <Widget>[
//             _filterItem(
//               context: context,
//               items: priceTypes,
//               title: _locale!.price,
//               value: state.priceType.priceTypeToStr(_locale),
//               onChanged: (value) {
//                 context
//                     .read<FilterCarPriceCubit>()
//                     .setPriceType(value.strToPriceType(_locale!));
//               },
//             ),
//             if (state.priceType == PriceType.earn)
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: <Widget>[
//                   Container(
//                     margin: const EdgeInsetsDirectional.only(
//                       start: 11,
//                       bottom: 0,
//                       top: 11,
//                     ),
//                     child: Text(
//                       _locale!.earn,
//                       style: TextStyles.textMediumBold,
//                     ),
//                   ),
//                   Stack(
//                     children: [
//                       FlutterSlider(
//                         values: [
//                           state.earnFrom.toDouble(),
//                           state.earnTo.toDouble(),
//                         ],
//                         min: 20.0,
//                         max: 2000.0,
//                         step: const FlutterSliderStep(
//                           step: 20,
//                         ),
//                         rangeSlider: true,
//                         jump: true,
//                         handlerAnimation:
//                             const FlutterSliderHandlerAnimation(scale: 1),
//                         handler: FlutterSliderHandler(
//                           child: Container(),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             border: Border.all(color: AppColors.accentColor),
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                         rightHandler: FlutterSliderHandler(
//                           child: Container(),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             border: Border.all(color: AppColors.accentColor),
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                         handlerHeight: 18,
//                         handlerWidth: 18,
//                         tooltip: FlutterSliderTooltip(
//                           alwaysShowTooltip: false,
//                           disabled: true,
//                         ),
//                         onDragging: (handlerIndex, lowerValue, upperValue) {
//                           if (lowerValue is! String) {
//                             context
//                                 .read<FilterCarPriceCubit>()
//                                 .setEarnFrom((lowerValue as double).toInt());
//                           }

//                           if (upperValue is! String) {
//                             context
//                                 .read<FilterCarPriceCubit>()
//                                 .setEarnTo((upperValue as double).toInt());
//                           }
//                         },
//                         trackBar: FlutterSliderTrackBar(
//                           activeTrackBarHeight: 11,
//                           inactiveTrackBarHeight: 11,
//                           activeTrackBar: BoxDecoration(
//                             color: AppColors.accentColor,
//                             borderRadius: BorderRadius.circular(7),
//                           ),
//                           inactiveTrackBar: BoxDecoration(
//                             color: const Color(0xfff4f4f7),
//                             borderRadius: BorderRadius.circular(10.5),
//                             border: Border.all(
//                               color: Colors.black.withOpacity(0.02),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Align(
//                         alignment: Alignment.bottomCenter,
//                         child: Container(
//                           margin: const EdgeInsetsDirectional.only(top: 32),
//                           child: Row(
//                             children: [
//                               const SizedBox(width: 14),
//                               Expanded(
//                                 child: Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: <Widget>[
//                                     Row(
//                                       children: <Widget>[
//                                         Text(
//                                           _locale!.currency,
//                                           style: TextStyles.textSmall.copyWith(
//                                             color: Colors.black,
//                                             fontSize: 8,
//                                           ),
//                                         ),
//                                         Text(
//                                           ' ${addCommas(state.earnFrom)}',
//                                           style: TextStyles.textSmall.copyWith(
//                                             color: Colors.black,
//                                             fontSize: 8,
//                                           ),
//                                         )
//                                       ],
//                                     ),
//                                     Row(
//                                       children: <Widget>[
//                                         Text(
//                                           _locale!.currency,
//                                           style: TextStyles.textSmall.copyWith(
//                                             color: Colors.black,
//                                             fontSize: 8,
//                                           ),
//                                         ),
//                                         Text(
//                                           ' ${addCommas(state.earnTo)}',
//                                           style: TextStyles.textSmall.copyWith(
//                                             color: Colors.black,
//                                             fontSize: 8,
//                                           ),
//                                         )
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               const SizedBox(width: 14),
//                             ],
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ],
//               ),
//             if (state.priceType == PriceType.pay)
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: <Widget>[
//                   Container(
//                     margin: const EdgeInsetsDirectional.only(
//                       start: 11,
//                       bottom: 0,
//                       top: 11,
//                     ),
//                     child: Text(
//                       _locale!.pay,
//                       style: TextStyles.textMediumBold,
//                     ),
//                   ),
//                   Stack(
//                     children: [
//                       FlutterSlider(
//                         values: [
//                           state.payFrom.toDouble(),
//                           state.payTo.toDouble(),
//                         ],
//                         min: 20.0,
//                         max: 2000.0,
//                         step: const FlutterSliderStep(
//                           step: 20,
//                         ),
//                         rangeSlider: true,
//                         jump: true,
//                         handlerAnimation:
//                             const FlutterSliderHandlerAnimation(scale: 1),
//                         handler: FlutterSliderHandler(
//                           child: Container(),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             border: Border.all(color: AppColors.accentColor),
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                         rightHandler: FlutterSliderHandler(
//                           child: Container(),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             border: Border.all(color: AppColors.accentColor),
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                         handlerHeight: 18,
//                         handlerWidth: 18,
//                         tooltip: FlutterSliderTooltip(
//                           alwaysShowTooltip: false,
//                           disabled: true,
//                         ),
//                         onDragging: (handlerIndex, lowerValue, upperValue) {
//                           if (lowerValue is! String) {
//                             context
//                                 .read<FilterCarPriceCubit>()
//                                 .setPayFrom((lowerValue as double).toInt());
//                           }

//                           if (upperValue is! String) {
//                             context
//                                 .read<FilterCarPriceCubit>()
//                                 .setPayTo((upperValue as double).toInt());
//                           }
//                         },
//                         trackBar: FlutterSliderTrackBar(
//                           activeTrackBarHeight: 11,
//                           inactiveTrackBarHeight: 11,
//                           activeTrackBar: BoxDecoration(
//                             color: AppColors.accentColor,
//                             borderRadius: BorderRadius.circular(7),
//                           ),
//                           inactiveTrackBar: BoxDecoration(
//                             color: const Color(0xfff4f4f7),
//                             borderRadius: BorderRadius.circular(10.5),
//                             border: Border.all(
//                               color: Colors.black.withOpacity(0.02),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Align(
//                         alignment: Alignment.bottomCenter,
//                         child: Container(
//                           margin: const EdgeInsetsDirectional.only(top: 32),
//                           child: Row(
//                             children: [
//                               const SizedBox(width: 14),
//                               Expanded(
//                                 child: Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: <Widget>[
//                                     Row(
//                                       children: <Widget>[
//                                         Text(
//                                           _locale!.currency,
//                                           style: TextStyles.textSmall.copyWith(
//                                             color: Colors.black,
//                                             fontSize: 8,
//                                           ),
//                                         ),
//                                         Text(
//                                           ' ${addCommas(state.payFrom)}',
//                                           style: TextStyles.textSmall.copyWith(
//                                             color: Colors.black,
//                                             fontSize: 8,
//                                           ),
//                                         )
//                                       ],
//                                     ),
//                                     Row(
//                                       children: <Widget>[
//                                         Text(
//                                           _locale!.currency,
//                                           style: TextStyles.textSmall.copyWith(
//                                             color: Colors.black,
//                                             fontSize: 8,
//                                           ),
//                                         ),
//                                         Text(
//                                           ' ${addCommas(state.payTo)}',
//                                           style: TextStyles.textSmall.copyWith(
//                                             color: Colors.black,
//                                             fontSize: 8,
//                                           ),
//                                         )
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               const SizedBox(width: 14),
//                             ],
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ],
//               ),
//           ],
//         );
//       },
//     );
//   }

//   Widget _filterItem({
//     required BuildContext context,
//     required String title,
//     String? value,
//     required List<String> items,
//     dynamic Function(String)? onChanged,
//     bool removeTopMargin = false,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: <Widget>[
//         Container(
//           margin: EdgeInsetsDirectional.only(
//             start: StyleConsts.margin,
//             bottom: 2,
//             top: removeTopMargin ? 0 : StyleConsts.mediumMargin,
//           ),
//           child: Text(
//             title,
//             style: TextStyles.textMediumBold,
//           ),
//         ),
//         CustomDropdownButton(
//           isDense: true,
//           theMenuItemsWidth: (MediaQuery.of(context).size.width * 0.90) - 35,
//           elevation: 8,
//           value: value,
//           items: [
//             ...items
//                 .map(
//                   (e) => DropdownMenuItem(
//                     value: e,
//                     child: Text(e),
//                   ),
//                 )
//                 .toList(),
//           ],
//           onChanged: onChanged,
//         ),
//       ],
//     );
//   }
// }
