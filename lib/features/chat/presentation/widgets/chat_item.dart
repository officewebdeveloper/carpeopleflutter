import 'package:flutter/material.dart';
import 'package:swappy/core/util/app_util.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_image.dart';

class ChatItem extends StatelessWidget {
  final String? name;
  final String? message;
  final String time;
  final String? image;
  final bool? hasNew;
  final VoidCallback onTap;

  const ChatItem({
    Key? key,
    required this.name,
    required this.message,
    required this.time,
    required this.image,
    required this.hasNew,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        top: StyleConsts.margin,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
        color: Colors.white,
        border: Border.all(
          color: const Color(0x07000000),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0c262728),
            offset: Offset(0, 0),
            blurRadius: 4,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ClipRRect(
                  child: SizedBox(
                    height: 62,
                    width: 62,
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.blue[50],
                      child: Center(
                        child: image != null
                            ? SizedBox(
                                width: 62,
                                height: 62,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(50.0),
                                  child: CustomImage(
                                    imageUrl: AppUtil.resizeProfileImage(
                                      62,
                                      image!,
                                    ),
                                    width: 62,
                                    height: 62,
                                    placeHolder: Image.asset(
                                      AppImages.placeHolder,
                                      height: 62,
                                      width: 62,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              )
                            : Text(
                                name!.substring(0, 1).toUpperCase(),
                                style: const TextStyle(
                                  color: AppColors.accentColor,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Container(
                            margin: const EdgeInsets.symmetric(
                              vertical: 8.0,
                              horizontal: StyleConsts.padding,
                            ),
                            child: Row(
                              children: [
                                Text(
                                  name!,
                                  style: TextStyles.textMediumBold,
                                ),
                                if (hasNew!)
                                  Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 4.0,
                                    ),
                                    height: 5,
                                    width: 5,
                                    decoration: BoxDecoration(
                                      color: AppColors.accentColor,
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                  )
                              ],
                            ),
                          ),
                          Text(
                            time,
                            style: TextStyles.textSmall.copyWith(
                              color: AppColors.textSubtitleColor,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: StyleConsts.padding,
                        ),
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          message!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyles.textSmall.copyWith(
                            color: AppColors.textSubtitleColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
