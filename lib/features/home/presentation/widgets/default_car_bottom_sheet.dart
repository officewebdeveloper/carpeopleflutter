import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/bottom_sheet_handle.dart';
import '../../../../core/widgets/custom_divider.dart';
import 'default_car_item.dart';

class DefaultCarBottomSheet extends StatelessWidget {
  final List<DefaultCarItem> cars;
  final VoidCallback onUploadMyCarTap;

  const DefaultCarBottomSheet(
    this.cars, {
    Key? key,
    required this.onUploadMyCarTap,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;

    return SafeArea(
      top: false,
      right: false,
      left: false,
      child: DraggableScrollableSheet(
        initialChildSize: 0.3,
        minChildSize: 0.3,
        maxChildSize: 0.75,
        expand: false,
        builder: (context, scrollController) => Column(
          children: [
            const BottomSheetHandle(),
            const SizedBox(height: StyleConsts.mediumMargin),
            Container(
              margin: const EdgeInsetsDirectional.only(
                bottom: StyleConsts.textMargin,
                start: StyleConsts.mediumMargin,
                end: StyleConsts.mediumMargin,
              ),
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                locale.selectDefaultCarDetail,
                style: TextStyles.textMediumBold.copyWith(fontSize: 12),
              ),
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                padding: const EdgeInsetsDirectional.only(
                  start: StyleConsts.mediumMargin,
                  end: StyleConsts.mediumMargin,
                ),
                itemCount: cars.length,
                itemBuilder: (context, index) => cars[index],
              ),
            ),
            // const CustomDivider(
            //   verticalMargin: VerticalMargin(bottom: StyleConsts.padding),
            // ),
            // CustomRow(
            //   horizontalMargin: const HorizontalMargin.symmetric(
            //     margin: StyleConsts.padding,
            //   ),
            //   child: CustomButton(
            //     onTap: onUploadMyCarTap,
            //     title: cars.isNotEmpty ? locale.postNewCar : locale.uploadMyCar,
            //     width: double.infinity,
            //     margin: EdgeInsets.zero,
            //   ),
            // ),
            const SizedBox(height: StyleConsts.padding)
          ],
        ),
      ),
    );
  }
}
