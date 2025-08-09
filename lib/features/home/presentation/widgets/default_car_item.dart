import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../domain/entities/car_class.dart';
import '../cubit/default_calculate_car_cubit.dart';

class DefaultCarItem extends StatelessWidget {
  final String? id;
  final int index;
  final String? carImage;
  final String carName;
  final bool isPriced;
  final CarClass? carClass;
  final num? price;

  const DefaultCarItem({
    Key? key,
    required this.id,
    required this.index,
    required this.carImage,
    required this.carName,
    required this.isPriced,
    required this.carClass,
    required this.price,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //final controller = Get.put(GetStorageController());
    return BlocBuilder<DefaultCalculateCarCubit, Map<String, dynamic>>(
      builder: (context, state) {
        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              // onTap: () {
              //   // context.read<DefaultCalculateCarCubit>().setSelectedIndex({
              //   //   "index": index,
              //   //   "id": id,
              //   // });
              //   // controller.updateDefaultCar(index);
              //   // controller.updateDefaultCarId(id);
              //   // controller.updateDefaultCarStatus(isPriced ? 1 : 0);

              //   // Navigator.of(context).pop();
              //   // AppUtil.getAds(context);
              // },
              child: Padding(
                padding: const EdgeInsets.all(3.0),
                child: Row(
                  children: <Widget>[
                    SizedBox(
                      width: 75,
                      height: 42,
                      child: ClipRRect(
                        borderRadius:
                            BorderRadius.circular(StyleConsts.borderRadius),
                        child: CustomImage(
                          imageUrl: AppUtil.resizeCarImage(
                            context,
                            carImage ?? "",
                          ),
                          placeHolder: Image.asset(
                            AppImages.mainPlaceholder,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsetsDirectional.only(start: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              carName,
                              style: TextStyles.textSmallBold,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (carClass != null)
                              Row(
                                children: [
                                  Text(
                                    "${AppLocalizations.of(context)!.className} ",
                                    style: TextStyles.textSmall,
                                  ),
                                  Container(
                                    width: 16,
                                    height: 16,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.accentColor,
                                    ),
                                    padding: const EdgeInsetsDirectional.only(
                                        top: 2, start: 1),
                                    child: Center(
                                      child: Text(
                                        (carClass!.className ?? "-")
                                            .replaceAll("Class ", ""),
                                        style:
                                            TextStyles.textSmallBold.copyWith(
                                          color: Colors.white,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                    CustomCheckBox(
                      size: 18,
                      // ignore: avoid_bool_literals_in_conditional_expressions
                      isChecked: index == state["index"] ? true : false,
                      margin: const EdgeInsetsDirectional.only(
                        end: 18,
                      ),
                      onTap: () {
                        //Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
