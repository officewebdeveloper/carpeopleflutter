import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/location_picker_type.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_bottom_sheet.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../new_car/presentation/cubit/pickup_location_cubit.dart';
import '../../../swap_detail/presentation/bloc/location_operation_bloc.dart';

class ConfirmLocationBottomSheet extends StatefulWidget {
  final String? address;
  final double? latitude;
  final double? longitude;
  final LocationPickerType? locationPickerType;
  final String? senderUserId;
  final String? receiverUserId;
  final String? swapId;

  const ConfirmLocationBottomSheet({
    Key? key,
    required this.address,
    required this.locationPickerType,
    required this.latitude,
    required this.longitude,
    this.senderUserId,
    this.receiverUserId,
    this.swapId,
  }) : super(key: key);

  @override
  State<ConfirmLocationBottomSheet> createState() =>
      _ConfirmLocationBottomSheetState();
}

class _ConfirmLocationBottomSheetState
    extends State<ConfirmLocationBottomSheet> {
  late TextEditingController addressController;
  @override
  void initState() {
    super.initState();
    addressController = TextEditingController();
    addressController.text = widget.address!;
  }

  @override
  void dispose() {
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;

    return KeyboardDismisser(
      child: CustomBottomSheet(
        children: [
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Container(
                margin: const EdgeInsetsDirectional.only(
                  bottom: StyleConsts.textMargin,
                ),
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  locale.confirmLocation,
                  style: TextStyles.textTitleMediumBold,
                ),
              ),
            ],
          ),
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Text(
                locale.confirmLocationDetail,
                style: TextStyles.textMedium.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.padding,
              end: StyleConsts.padding,
            ),
            child: TextField(
              style: TextStyles.textSmall,
              maxLines: 6,
              controller: addressController,
              keyboardType: TextInputType.streetAddress,
              decoration: TextFieldDecoration.inputDecoration(
                context,
                locale.location,
                textStyle: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
                verticalPadding: StyleConsts.mediumMargin,
              ),
            ),
          ),
          const CustomDivider(
            verticalMargin:
                VerticalMargin.symmetric(margin: StyleConsts.padding),
          ),
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.padding,
              end: StyleConsts.padding,
              bottom: StyleConsts.padding,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: CustomButton(
                    onTap: onBackTap,
                    title: locale.cancel,
                    width: double.infinity,
                    margin: const EdgeInsetsDirectional.only(
                      end: StyleConsts.margin,
                    ),
                    color: AppColors.lightButtonBG,
                    textColor: AppColors.textSubtitleColor,
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    onTap: onConfirmTap,
                    title: locale.confirm,
                    width: double.infinity,
                    margin: const EdgeInsetsDirectional.only(
                        start: StyleConsts.margin),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  void onBackTap() {
    Navigator.of(context).pop();
  }

  void onConfirmTap() {
    try {
      if (widget.locationPickerType == LocationPickerType.setNewAdLocation) {
        final String? result = context.read<PickupLocationCubit>().setLocation(
              context,
              addressController.text.trim(),
              widget.latitude,
              widget.longitude,
            );
        if (result != null) {
          AppUtil.showToast(result);
        } else {
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        }
      } else if (widget.locationPickerType ==
          LocationPickerType.changePickupAndReturnLocation) {
        Navigator.pop(context);
        AppUtil.showLoading(context);
        context.read<LocationOperationBloc>().add(
              PostChangeLocationEvent(
                widget.senderUserId,
                {
                  "address": addressController.text.trim(),
                  "latitude": widget.latitude,
                  "longitude": widget.longitude,
                  "swapId": widget.swapId,
                  "senderUserId": widget.senderUserId,
                  "receiverUserId": widget.receiverUserId,
                },
              ),
            );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
