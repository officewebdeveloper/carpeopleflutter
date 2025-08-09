import 'package:flutter/material.dart';
import 'package:swappy/core/util/app_util.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../domain/entities/swap_request.dart';

class MainCarImageWidget extends StatelessWidget {
  const MainCarImageWidget({
    Key? key,
    required this.isMe,
    required this.request,
  }) : super(key: key);

  final bool isMe;
  final SwapRequest? request;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.transparent,
      child: Container(
        decoration: const BoxDecoration(color: Colors.transparent),
        child: ClipRRect(
          borderRadius: BorderRadius.zero,
          child: CustomImage(
            imageUrl: AppUtil.resizeCarImage(
              context,
              isMe
                  ? request!.receiverSwapAdReq!.adFiles!.first.imageUrl!
                  : request!.senderSwapAdReq!.adFiles!.first.imageUrl!,
            ),
            placeHolder: Image.asset(
              AppImages.mainPlaceholder,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
