import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/verified.dart';
import '../../../profile/domain/entities/user.dart';

class NotificationImage extends StatelessWidget {
  const NotificationImage({
    Key? key,
    required this.isSystemMessage,
    required this.image,
    required this.user,
  }) : super(key: key);

  final bool isSystemMessage;
  final String? image;
  final User? user;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        top: StyleConsts.mediumMargin,
      ),
      width: 48,
      child: Stack(
        children: [
          SizedBox(
            height: 48,
            width: 48,
            child: CircleAvatar(
                radius: 50,
                backgroundColor:
                    isSystemMessage ? const Color(0xff5cc6e0) : Colors.blue[50],
                child: isSystemMessage
                    ? Text(
                        AppLocalizations.of(context)!.carpeopleTwoLines,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontFamily: 'FredokaOne',
                          fontWeight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.center,
                      )
                    : SizedBox(
                        width: 48,
                        height: 48,
                        child: ClipOval(
                          child: CustomImage(
                            imageUrl: AppUtil.resizeProfileImage(
                              48,
                              image ?? "",
                            ),
                            width: 48,
                            height: 48,
                            placeHolder: Image.asset(
                              AppImages.placeHolder,
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      )),
          ),
          Verified(
            verified: !isSystemMessage && AppUtil.isUserVerified(user),
            end: 0,
          ),
        ],
      ),
    );
  }
}
